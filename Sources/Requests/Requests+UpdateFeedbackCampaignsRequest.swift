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
    public struct UpdateFeedbackCampaignsRequest: Codable, Hashable, Sendable {
        /// The block id for the editable block that the feedback addresses.
        public let blockId: Int?
        /// The status of feedback.
        public let isComplete: Bool?
        /// The content of the feedback.
        public let message: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            blockId: Int? = nil,
            isComplete: Bool? = nil,
            message: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.blockId = blockId
            self.isComplete = isComplete
            self.message = message
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.blockId = try container.decodeIfPresent(Int.self, forKey: .blockId)
            self.isComplete = try container.decodeIfPresent(Bool.self, forKey: .isComplete)
            self.message = try container.decodeIfPresent(String.self, forKey: .message)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.blockId, forKey: .blockId)
            try container.encodeIfPresent(self.isComplete, forKey: .isComplete)
            try container.encodeIfPresent(self.message, forKey: .message)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case blockId = "block_id"
            case isComplete = "is_complete"
            case message
        }
    }
}