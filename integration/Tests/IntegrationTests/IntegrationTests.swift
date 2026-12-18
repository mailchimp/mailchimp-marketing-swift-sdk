// Integration tests for the Mailchimp Swift package.
//
// These tests depend on the SDK as a Swift package (see ../../run.sh) and make
// real requests to https://api.mailchimp.com. The steps run in order because
// later steps use IDs from earlier ones, and the test cleans up the member and
// contact it creates.

import CryptoKit
import Foundation
import Mailchimp
import XCTest

private let tokenVariable = "MAILCHIMP_MARKETING_INTEGRATION_TEST_TOKEN"
private let emailVariable = "MAILCHIMP_MARKETING_INTEGRATION_TEST_EMAIL"

private func environment(_ name: String) -> String? {
    guard let value = ProcessInfo.processInfo.environment[name], !value.isEmpty else {
        return nil
    }
    return value
}

/// Tag each run's addresses so parallel or repeated runs never collide.
private func makeRunId() -> String {
    if let id = environment("GITHUB_RUN_ID") {
        return "\(id)-\(environment("GITHUB_RUN_ATTEMPT") ?? "1")"
    }
    return String(Int64(Date().timeIntervalSince1970 * 1000))
}

private func splitEmail(_ email: String) -> (local: String, domain: String) {
    let parts = email.split(separator: "@", maxSplits: 1).map(String.init)
    return (parts[0], parts.count > 1 ? parts[1] : "")
}

private func taggedEmail(_ baseEmail: String, _ tag: String, _ runId: String) -> String {
    let (local, domain) = splitEmail(baseEmail)
    return "\(local)+swift-\(tag)-\(runId)@\(domain)".lowercased()
}

private func subscriberHash(_ email: String) -> String {
    Insecure.MD5.hash(data: Data(email.lowercased().utf8))
        .map { String(format: "%02x", $0) }
        .joined()
}

private struct StepFailure: Error, CustomStringConvertible {
    let description: String
}

private func check(_ condition: Bool, _ message: @autoclosure () -> String) throws {
    if !condition {
        throw StepFailure(description: message())
    }
}

/// Runs one named step and prints its outcome, like a test runner would.
private func step(_ name: String, _ body: () async throws -> Void) async throws {
    do {
        try await body()
        print("ok - \(name)")
    } catch {
        print("not ok - \(name): \(error)")
        throw StepFailure(description: "\(name): \(error)")
    }
}

final class MailchimpMarketingAPITests: XCTestCase {
    func testMailchimpMarketingAPI() async throws {
        guard let token = environment(tokenVariable), let baseEmail = environment(emailVariable) else {
            XCTFail("\(tokenVariable) and \(emailVariable) must be set")
            return
        }

        let client = MailchimpClient(token: token)

        let runId = makeRunId()
        let memberEmail = taggedEmail(baseEmail, "member", runId)
        let contactEmail = taggedEmail(baseEmail, "contact", runId)
        print("Member: \(memberEmail)")
        print("Contact: \(contactEmail)")

        // An audience's ID is the same as its list's ID.
        var listId = ""
        var contactId: String?
        var memberCreated = false
        var memberDeleted = false
        var contactForgotten = false

        do {
            try await step("GET /3.0/ping") {
                let response = try await client.ping.list()
                try check(!(response.healthStatus ?? "").isEmpty, "ping returned no health_status")
            }

            try await step("GET /3.0/lists, creating a list if there are none") {
                let page = try await client.lists.list(count: 1)
                if let id = page.lists.first?.id, !id.isEmpty {
                    listId = id
                    return
                }

                let (local, domain) = splitEmail(baseEmail)
                let created = try await client.lists.create(
                    request: .init(
                        campaignDefaults: CreateListsRequestCampaignDefaults(
                            fromEmail: "\(local)@\(domain)",
                            fromName: "Mailchimp SDK integration tests",
                            language: "en",
                            subject: "SDK integration tests"
                        ),
                        contact: CreateListsRequestContact(
                            address1: "405 N Angier Ave NE",
                            city: "Atlanta",
                            company: "Mailchimp",
                            country: "US",
                            state: "GA",
                            zip: "30308"
                        ),
                        emailTypeOption: false,
                        name: "SDK integration tests",
                        permissionReminder: "You are receiving this because this address is used for SDK integration tests."
                    )
                )
                guard let id = created.id, !id.isEmpty else {
                    throw StepFailure(description: "creating a list returned no id")
                }
                listId = id
            }

            try await step("GET /3.0/lists/{list_id}") {
                let list = try await client.lists.get(listId: listId)
                try check(list.id == listId, "id = \(list.id ?? "nil"), want \(listId)")
            }

            try await step("POST /3.0/lists/{list_id}/members") {
                let member = try await client.lists.createMember(
                    listId: listId,
                    request: .init(emailAddress: memberEmail, status: .subscribed)
                )
                memberCreated = true
                let email = member.emailAddress?.lowercased()
                try check(email == memberEmail, "email_address = \(email ?? "nil"), want \(memberEmail)")
                try check(member.status == .subscribed, "status = \(String(describing: member.status)), want subscribed")
            }

            try await step("POST /3.0/audiences/{audience_id}/contacts") {
                let contact = try await client.audiences.createAudienceContact(
                    audienceId: listId,
                    request: .init(
                        emailChannel: CreateAudienceContactRequestEmailChannel(
                            email: contactEmail,
                            marketingConsent: CreateAudienceContactRequestEmailChannelMarketingConsent(status: .confirmed)
                        )
                    )
                )
                guard let id = contact.id, !id.isEmpty else {
                    throw StepFailure(description: "creating a contact returned no id")
                }
                contactId = id
            }

            let createdContactId = contactId ?? ""

            try await step("GET /3.0/audiences/{audience_id}/contacts/{contact_id} has source API - Generic") {
                let contact = try await client.audiences.getAudienceContact(audienceId: listId, contactId: createdContactId)
                try check(contact.id == createdContactId, "id = \(contact.id ?? "nil"), want \(createdContactId)")
                let sourceName = contact.source?.name
                try check(sourceName == "API - Generic", "source.name = \(sourceName ?? "nil"), want API - Generic")
            }

            try await step("PATCH /3.0/audiences/{audience_id}/contacts/{contact_id} sets FNAME") {
                let contact = try await client.audiences.patchAudienceContact(
                    audienceId: listId,
                    contactId: createdContactId,
                    request: .init(mergeFields: ["FNAME": .string("Freddie")])
                )
                let fname = contact.mergeFields?["FNAME"]
                try check(fname == .string("Freddie"), "merge_fields.FNAME = \(String(describing: fname)), want Freddie")
            }

            try await step("POST /3.0/audiences/{audience_id}/contacts/{contact_id}/actions/forget") {
                try await client.audiences.postAudiencesContactsActionsForget(audienceId: listId, contactId: createdContactId)
                contactForgotten = true
            }

            try await step("POST /3.0/lists/{list_id}/members/{subscriber_hash}/actions/delete-permanent") {
                try await client.lists.createMemberActionDeletePermanent(
                    listId: listId,
                    subscriberHash: subscriberHash(memberEmail)
                )
                memberDeleted = true
            }

            try await step("GET /3.0/batches") {
                _ = try await client.batches.list(count: 1)
            }

            try await step("GET /3.0/ecommerce/stores") {
                _ = try await client.ecommerce.listStores(count: 1)
            }
        } catch {
            XCTFail("\(error)")
        }

        // If a step failed partway through, still remove what this run created.
        if let contactId, !contactForgotten {
            do {
                try await client.audiences.postAudiencesContactsActionsForget(audienceId: listId, contactId: contactId)
            } catch {
                print("Cleanup: forgetting the contact failed: \(error)")
            }
        }
        if memberCreated && !memberDeleted {
            do {
                try await client.lists.createMemberActionDeletePermanent(
                    listId: listId,
                    subscriberHash: subscriberHash(memberEmail)
                )
            } catch {
                print("Cleanup: deleting the member failed: \(error)")
            }
        }
    }
}
