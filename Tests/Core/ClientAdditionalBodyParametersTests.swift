// Copyright © 2026 Intuit Inc.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//
// SPDX-License-Identifier: Apache-2.0

import Mailchimp
import Foundation
import Testing

@Suite("Client Additional Body Parameters Tests") struct ClientAdditionalBodyParametersTests {
    @Test func testAdditionalBodyPropertiesAreMergedIntoJSONBody() async throws {
        let baselineBody = try #require(try await captureJSONBody())
        let additionalBodyProperties: [String: JSONValue] = [
            "fernExtraString": "beta",
            "fernExtraBool": true,
            "fernExtraNumber": 42,
            "fernExtraNull": .null,
            "fernExtraNested": [
                "enabled": false,
                "values": [1.5, "two", ["three": 3]],
            ],
        ]
        let mergedBody = try #require(
            try await captureJSONBody(additionalBodyProperties: additionalBodyProperties))
        let expectedBody = baselineBody.merging(additionalBodyProperties) { _, extra in extra }
        try #require(mergedBody == expectedBody)
    }

    @Test func testAdditionalBodyPropertiesOverrideGeneratedFields() async throws {
        let baselineBody = try #require(try await captureJSONBody())
        let overriddenKey = try #require(baselineBody.keys.sorted().first)
        let mergedBody = try #require(
            try await captureJSONBody(additionalBodyProperties: [overriddenKey: "fern-override"]))
        var expectedBody = baselineBody
        expectedBody[overriddenKey] = "fern-override"
        try #require(mergedBody == expectedBody)
    }

    @Test func testEmptyAdditionalBodyPropertiesLeaveJSONBodyUnchanged() async throws {
        let baselineBody = try await captureJSONBody()
        let bodyWithEmptyAdditionalProperties = try await captureJSONBody(
            additionalBodyParameters: [:], additionalBodyProperties: [:])
        try #require(baselineBody == bodyWithEmptyAdditionalProperties)
    }

    @Test func testAdditionalBodyParametersAreMergedAsJSONStrings() async throws {
        let baselineBody = try #require(try await captureJSONBody())
        let additionalBodyParameters: [String: String] = [
            "fernExtraString": "beta",
            "fernExtraFlag": "true",
        ]
        let mergedBody = try #require(
            try await captureJSONBody(additionalBodyParameters: additionalBodyParameters))
        let expectedBody = baselineBody.merging(additionalBodyParameters.mapValues(JSONValue.string)) { _, extra in
            extra
        }
        try #require(mergedBody == expectedBody)
    }

    @Test func testAdditionalBodyParametersOverrideGeneratedFields() async throws {
        let baselineBody = try #require(try await captureJSONBody())
        let overriddenKey = try #require(baselineBody.keys.sorted().first)
        let mergedBody = try #require(
            try await captureJSONBody(additionalBodyParameters: [overriddenKey: "fern-override"]))
        var expectedBody = baselineBody
        expectedBody[overriddenKey] = .string("fern-override")
        try #require(mergedBody == expectedBody)
    }

    @Test func testAdditionalBodyPropertiesTakePrecedenceOverAdditionalBodyParameters() async throws {
        let baselineBody = try #require(try await captureJSONBody())
        let mergedBody = try #require(
            try await captureJSONBody(
                additionalBodyParameters: ["fernShared": "from-parameters", "fernOnlyParameters": "a"],
                additionalBodyProperties: ["fernShared": true, "fernOnlyProperties": 1]
            ))
        var expectedBody = baselineBody
        expectedBody["fernShared"] = .bool(true)
        expectedBody["fernOnlyParameters"] = .string("a")
        expectedBody["fernOnlyProperties"] = .number(1)
        try #require(mergedBody == expectedBody)
    }

    private func captureJSONBody(
        additionalBodyParameters: [String: String]? = nil,
        additionalBodyProperties: [String: JSONValue]? = nil
    ) async throws -> [String: JSONValue]? {
        let stub = HTTPStub()
        stub.setResponse(body: Foundation.Data("{}".utf8))

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.accountExports.create(
                request: .init(includeStages: [
                    .audiences,
                    .galleryFiles
                ]),
                requestOptions: RequestOptions(additionalHeaders: stub.headers, additionalBodyParameters: additionalBodyParameters, additionalBodyProperties: additionalBodyProperties)
            )

        } catch {
        }
        let request = try #require(stub.takeLastRequest())
        return try decodeJSONObjectBody(of: request)
    }

    @Test func testAdditionalBodyPropertiesCreateBodyWhenEndpointHasNoBody() async throws {
        let additionalBodyProperties: [String: JSONValue] = [
            "fernExtraString": "beta",
            "fernExtraNested": ["enabled": true, "values": [1, 2, 3]],
        ]
        let body = try await captureNoBodyEndpointBody(additionalBodyProperties: additionalBodyProperties)
        try #require(body == additionalBodyProperties)
    }

    @Test func testAdditionalBodyParametersCreateBodyWhenEndpointHasNoBody() async throws {
        let body = try await captureNoBodyEndpointBody(additionalBodyParameters: ["fernExtraString": "beta"])
        try #require(body == ["fernExtraString": .string("beta")])
    }

    @Test func testNoBodyIsSentWithoutAdditionalBodyProperties() async throws {
        let body = try await captureNoBodyEndpointBody()
        try #require(body == nil)
    }

    private func captureNoBodyEndpointBody(
        additionalBodyParameters: [String: String]? = nil,
        additionalBodyProperties: [String: JSONValue]? = nil
    ) async throws -> [String: JSONValue]? {
        let stub = HTTPStub()
        stub.setResponse(body: Foundation.Data("{}".utf8))

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.audiences.deleteAudienceContact(
                audienceId: "audience_id",
                contactId: "contact_id",
                requestOptions: RequestOptions(additionalHeaders: stub.headers, additionalBodyParameters: additionalBodyParameters, additionalBodyProperties: additionalBodyProperties)
            )

        } catch {
        }
        let request = try #require(stub.takeLastRequest())
        return try decodeJSONObjectBody(of: request)
    }

    @Test func testAdditionalBodyPropertiesAreNotSentForGetRequests() async throws {
        let stub = HTTPStub()
        stub.setResponse(body: Foundation.Data("{}".utf8))
        let additionalBodyParameters: [String: String]? = ["fernExtraString": "beta"]
        let additionalBodyProperties: [String: JSONValue]? = ["fernExtraBool": true]

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers, additionalBodyParameters: additionalBodyParameters, additionalBodyProperties: additionalBodyProperties))

        } catch {
        }
        let request = try #require(stub.takeLastRequest())
        try #require(readBody(of: request) == nil)
    }

    private func decodeJSONObjectBody(of request: Networking.URLRequest) throws -> [String: JSONValue]? {
        guard let body = readBody(of: request), !body.isEmpty else {
            return nil
        }
        return try Foundation.JSONDecoder().decode([String: JSONValue].self, from: body)
    }

    private func readBody(of request: Networking.URLRequest) -> Foundation.Data? {
        if let body = request.httpBody {
            return body
        }
        guard let stream = request.httpBodyStream else {
            return nil
        }
        stream.open()
        defer { stream.close() }
        var data = Foundation.Data()
        let bufferSize = 4096
        var buffer = [UInt8](repeating: 0, count: bufferSize)
        while stream.hasBytesAvailable {
            let count = stream.read(&buffer, maxLength: bufferSize)
            if count <= 0 {
                break
            }
            data.append(buffer, count: count)
        }
        return data
    }
}
