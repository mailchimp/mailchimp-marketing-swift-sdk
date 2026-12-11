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
public struct CreateCampaignsRequestRecipients: Codable, Hashable, Sendable {
    /// The unique list id.
    public let listId: String
    /// An object representing all segmentation options. This object should contain a `saved_segment_id` to use an existing segment, or you can create a new segment by including both `match` and `conditions` options.
    public let segmentOpts: CreateCampaignsRequestRecipientsSegmentOpts?
    /// The target and excluded segments for the new campaign. If `segment_opts` is sent too, as when another campaign's GET recipients are copied, it must describe the target these segments give the campaign, or the request returns an error. Up to 10 segments in each list.
    public let segments: CreateCampaignsRequestRecipientsSegments?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        listId: String,
        segmentOpts: CreateCampaignsRequestRecipientsSegmentOpts? = nil,
        segments: CreateCampaignsRequestRecipientsSegments? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.listId = listId
        self.segmentOpts = segmentOpts
        self.segments = segments
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.listId = try container.decode(String.self, forKey: .listId)
        self.segmentOpts = try container.decodeIfPresent(CreateCampaignsRequestRecipientsSegmentOpts.self, forKey: .segmentOpts)
        self.segments = try container.decodeIfPresent(CreateCampaignsRequestRecipientsSegments.self, forKey: .segments)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.listId, forKey: .listId)
        try container.encodeIfPresent(self.segmentOpts, forKey: .segmentOpts)
        try container.encodeIfPresent(self.segments, forKey: .segments)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case listId = "list_id"
        case segmentOpts = "segment_opts"
        case segments
    }
}