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
    public struct CreateConnectedSitesRequest: Codable, Hashable, Sendable {
        /// The connected site domain.
        public let domain: String
        /// The unique identifier for the site.
        public let foreignId: String
        /// The unique identifier for the list associated with the connected site. Optional on create. Required before enabling the Mailchimp tracking pixel.
        public let listId: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            domain: String,
            foreignId: String,
            listId: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.domain = domain
            self.foreignId = foreignId
            self.listId = listId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.domain = try container.decode(String.self, forKey: .domain)
            self.foreignId = try container.decode(String.self, forKey: .foreignId)
            self.listId = try container.decodeIfPresent(String.self, forKey: .listId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.domain, forKey: .domain)
            try container.encode(self.foreignId, forKey: .foreignId)
            try container.encodeIfPresent(self.listId, forKey: .listId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case domain
            case foreignId = "foreign_id"
            case listId = "list_id"
        }
    }
}