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

/// List settings for the campaign.
public struct CampaignRecipients: Codable, Hashable, Sendable {
    /// The unique list id.
    public let listId: String
    /// The name of the list.
    public let listName: String?
    /// Count of the recipients on the associated list. Formatted as an integer.
    public let recipientCount: Int?
    /// An object representing all segmentation options. This object should contain a `saved_segment_id` to use an existing segment, or you can create a new segment by including both `match` and `conditions` options.
    public let segmentOpts: CampaignRecipientsSegmentOpts?
    /// A description of the [segment](https://mailchimp.com/help/save-and-manage-segments/) used for the campaign. Formatted as a string marked up with HTML.
    public let segmentText: String?
    /// The segments the campaign is sent to or excludes.
    public let segments: CampaignRecipientsSegments?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        listId: String,
        listName: String? = nil,
        recipientCount: Int? = nil,
        segmentOpts: CampaignRecipientsSegmentOpts? = nil,
        segmentText: String? = nil,
        segments: CampaignRecipientsSegments? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.listId = listId
        self.listName = listName
        self.recipientCount = recipientCount
        self.segmentOpts = segmentOpts
        self.segmentText = segmentText
        self.segments = segments
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.listId = try container.decode(String.self, forKey: .listId)
        self.listName = try container.decodeIfPresent(String.self, forKey: .listName)
        self.recipientCount = try container.decodeIfPresent(Int.self, forKey: .recipientCount)
        self.segmentOpts = try container.decodeIfPresent(CampaignRecipientsSegmentOpts.self, forKey: .segmentOpts)
        self.segmentText = try container.decodeIfPresent(String.self, forKey: .segmentText)
        self.segments = try container.decodeIfPresent(CampaignRecipientsSegments.self, forKey: .segments)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.listId, forKey: .listId)
        try container.encodeIfPresent(self.listName, forKey: .listName)
        try container.encodeIfPresent(self.recipientCount, forKey: .recipientCount)
        try container.encodeIfPresent(self.segmentOpts, forKey: .segmentOpts)
        try container.encodeIfPresent(self.segmentText, forKey: .segmentText)
        try container.encodeIfPresent(self.segments, forKey: .segments)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case listId = "list_id"
        case listName = "list_name"
        case recipientCount = "recipient_count"
        case segmentOpts = "segment_opts"
        case segmentText = "segment_text"
        case segments
    }
}