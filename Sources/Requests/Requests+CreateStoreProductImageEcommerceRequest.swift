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
    public struct CreateStoreProductImageEcommerceRequest: Codable, Hashable, Sendable {
        /// A unique identifier for the product image.
        public let id: String
        /// The URL for a product image.
        public let url: String
        /// The list of product variants using the image.
        public let variantIds: [CreateStoreProductImageEcommerceRequestVariantIdsItem]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            id: String,
            url: String,
            variantIds: [CreateStoreProductImageEcommerceRequestVariantIdsItem]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.id = id
            self.url = url
            self.variantIds = variantIds
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decode(String.self, forKey: .id)
            self.url = try container.decode(String.self, forKey: .url)
            self.variantIds = try container.decodeIfPresent([CreateStoreProductImageEcommerceRequestVariantIdsItem].self, forKey: .variantIds)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.id, forKey: .id)
            try container.encode(self.url, forKey: .url)
            try container.encodeIfPresent(self.variantIds, forKey: .variantIds)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case id
            case url
            case variantIds = "variant_ids"
        }
    }
}