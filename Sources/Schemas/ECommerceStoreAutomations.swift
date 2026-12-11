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

/// Details for the automations attached to this store.
public struct ECommerceStoreAutomations: Codable, Hashable, Sendable {
    /// abandonedBrowse automation details. abandonedBrowse is also known as Product Retargeting Email or Retarget Site Visitors on the web.
    public let abandonedBrowse: ECommerceStoreAutomationsAbandonedBrowse?
    /// abandonedCart automation details.
    public let abandonedCart: ECommerceStoreAutomationsAbandonedCart?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        abandonedBrowse: ECommerceStoreAutomationsAbandonedBrowse? = nil,
        abandonedCart: ECommerceStoreAutomationsAbandonedCart? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.abandonedBrowse = abandonedBrowse
        self.abandonedCart = abandonedCart
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.abandonedBrowse = try container.decodeIfPresent(ECommerceStoreAutomationsAbandonedBrowse.self, forKey: .abandonedBrowse)
        self.abandonedCart = try container.decodeIfPresent(ECommerceStoreAutomationsAbandonedCart.self, forKey: .abandonedCart)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.abandonedBrowse, forKey: .abandonedBrowse)
        try container.encodeIfPresent(self.abandonedCart, forKey: .abandonedCart)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case abandonedBrowse = "abandoned_browse"
        case abandonedCart = "abandoned_cart"
    }
}