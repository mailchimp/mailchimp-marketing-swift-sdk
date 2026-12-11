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

/// A list of the members in a segment snapshot.
public struct GetSegmentSnapshotContactIdListResponse: Codable, Hashable, Sendable {
    /// A list of link types and descriptions for the API schema documents.
    public let links: [GetSegmentSnapshotContactIdListResponseLinksItem]?
    /// A list of the members in a segment snapshot.
    public let members: [GetSegmentSnapshotContactIdListResponseMembersItem]?
    /// A cursor pointing to the last item on this page of the collection. Paginate through a collection of records by setting the `cursor` parameter on a subsequent request to this value.
    public let nextCursor: String?
    /// The total number of members in the snapshot. It is the same on each page.
    public let totalItems: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        links: [GetSegmentSnapshotContactIdListResponseLinksItem]? = nil,
        members: [GetSegmentSnapshotContactIdListResponseMembersItem]? = nil,
        nextCursor: String? = nil,
        totalItems: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.links = links
        self.members = members
        self.nextCursor = nextCursor
        self.totalItems = totalItems
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.links = try container.decodeIfPresent([GetSegmentSnapshotContactIdListResponseLinksItem].self, forKey: .links)
        self.members = try container.decodeIfPresent([GetSegmentSnapshotContactIdListResponseMembersItem].self, forKey: .members)
        self.nextCursor = try container.decodeIfPresent(String.self, forKey: .nextCursor)
        self.totalItems = try container.decodeIfPresent(Int.self, forKey: .totalItems)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.links, forKey: .links)
        try container.encodeIfPresent(self.members, forKey: .members)
        try container.encodeIfPresent(self.nextCursor, forKey: .nextCursor)
        try container.encodeIfPresent(self.totalItems, forKey: .totalItems)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case links = "_links"
        case members
        case nextCursor = "next_cursor"
        case totalItems = "total_items"
    }
}