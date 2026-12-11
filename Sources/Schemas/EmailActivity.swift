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

import Foundation

/// A list of a member's subscriber activity in a specific campaign, including opens, clicks, and bounces.
public struct EmailActivity: Codable, Hashable, Sendable {
    /// A list of link types and descriptions for the API schema documents.
    public let links: [EmailActivityLinksItem]?
    /// An array of objects, each showing an interaction with the email. Member activity limited to 1,000 open activities and 1,000 click activities per member per campaign.
    public let activity: [EmailActivityActivityItem]?
    /// The unique id for the campaign.
    public let campaignId: String?
    /// Email address for a subscriber.
    public let emailAddress: String?
    /// The MD5 hash of the lowercase version of the list member's email address.
    public let emailId: String?
    /// The unique id for the list.
    public let listId: String?
    /// The status of the list used, namely if it's deleted or disabled.
    public let listIsActive: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        links: [EmailActivityLinksItem]? = nil,
        activity: [EmailActivityActivityItem]? = nil,
        campaignId: String? = nil,
        emailAddress: String? = nil,
        emailId: String? = nil,
        listId: String? = nil,
        listIsActive: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.links = links
        self.activity = activity
        self.campaignId = campaignId
        self.emailAddress = emailAddress
        self.emailId = emailId
        self.listId = listId
        self.listIsActive = listIsActive
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.links = try container.decodeIfPresent([EmailActivityLinksItem].self, forKey: .links)
        self.activity = try container.decodeIfPresent([EmailActivityActivityItem].self, forKey: .activity)
        self.campaignId = try container.decodeIfPresent(String.self, forKey: .campaignId)
        self.emailAddress = try container.decodeIfPresent(String.self, forKey: .emailAddress)
        self.emailId = try container.decodeIfPresent(String.self, forKey: .emailId)
        self.listId = try container.decodeIfPresent(String.self, forKey: .listId)
        self.listIsActive = try container.decodeIfPresent(Bool.self, forKey: .listIsActive)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.links, forKey: .links)
        try container.encodeIfPresent(self.activity, forKey: .activity)
        try container.encodeIfPresent(self.campaignId, forKey: .campaignId)
        try container.encodeIfPresent(self.emailAddress, forKey: .emailAddress)
        try container.encodeIfPresent(self.emailId, forKey: .emailId)
        try container.encodeIfPresent(self.listId, forKey: .listId)
        try container.encodeIfPresent(self.listIsActive, forKey: .listIsActive)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case links = "_links"
        case activity
        case campaignId = "campaign_id"
        case emailAddress = "email_address"
        case emailId = "email_id"
        case listId = "list_id"
        case listIsActive = "list_is_active"
    }
}