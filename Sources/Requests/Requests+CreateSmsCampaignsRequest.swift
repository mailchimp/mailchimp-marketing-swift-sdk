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

extension Requests {
    public struct CreateSmsCampaignsRequest: Codable, Hashable, Sendable {
        /// The name of the campaign.
        public let name: String
        /// The numeric ID of the list to send the campaign to.
        public let listId: Int
        /// The ID of the folder to place this campaign in.
        public let folderId: String?
        /// The segment IDs to target for this campaign.
        public let segments: [Int]?
        /// The segment IDs to exclude from this campaign.
        public let excludedSegments: [Int]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            name: String,
            listId: Int,
            folderId: String? = nil,
            segments: [Int]? = nil,
            excludedSegments: [Int]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.name = name
            self.listId = listId
            self.folderId = folderId
            self.segments = segments
            self.excludedSegments = excludedSegments
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decode(String.self, forKey: .name)
            self.listId = try container.decode(Int.self, forKey: .listId)
            self.folderId = try container.decodeIfPresent(String.self, forKey: .folderId)
            self.segments = try container.decodeIfPresent([Int].self, forKey: .segments)
            self.excludedSegments = try container.decodeIfPresent([Int].self, forKey: .excludedSegments)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.name, forKey: .name)
            try container.encode(self.listId, forKey: .listId)
            try container.encodeIfPresent(self.folderId, forKey: .folderId)
            try container.encodeIfPresent(self.segments, forKey: .segments)
            try container.encodeIfPresent(self.excludedSegments, forKey: .excludedSegments)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case name
            case listId = "list_id"
            case folderId = "folder_id"
            case segments
            case excludedSegments = "excluded_segments"
        }
    }
}