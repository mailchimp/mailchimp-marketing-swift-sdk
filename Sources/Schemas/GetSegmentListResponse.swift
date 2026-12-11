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

/// A list of segments. Each segment contains only its metadata.
public struct GetSegmentListResponse: Codable, Hashable, Sendable {
    /// A list of link types and descriptions for the API schema documents.
    public let links: [GetSegmentListResponseLinksItem]?
    /// A cursor pointing to the last item on this page of the collection. Paginate through a collection of records by setting the `cursor` parameter on a subsequent request to this value.
    public let nextCursor: String?
    /// The segments of the list. The `read_only` property of each segment shows if you can update it.
    public let segments: [GetSegmentListResponseSegmentsItem]?
    /// The total number of segments that match the request. It does not change with `count` or `cursor`.
    public let totalItems: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        links: [GetSegmentListResponseLinksItem]? = nil,
        nextCursor: String? = nil,
        segments: [GetSegmentListResponseSegmentsItem]? = nil,
        totalItems: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.links = links
        self.nextCursor = nextCursor
        self.segments = segments
        self.totalItems = totalItems
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.links = try container.decodeIfPresent([GetSegmentListResponseLinksItem].self, forKey: .links)
        self.nextCursor = try container.decodeIfPresent(String.self, forKey: .nextCursor)
        self.segments = try container.decodeIfPresent([GetSegmentListResponseSegmentsItem].self, forKey: .segments)
        self.totalItems = try container.decodeIfPresent(Int.self, forKey: .totalItems)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.links, forKey: .links)
        try container.encodeIfPresent(self.nextCursor, forKey: .nextCursor)
        try container.encodeIfPresent(self.segments, forKey: .segments)
        try container.encodeIfPresent(self.totalItems, forKey: .totalItems)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case links = "_links"
        case nextCursor = "next_cursor"
        case segments
        case totalItems = "total_items"
    }
}