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

/// abandonedBrowse automation details. abandonedBrowse is also known as Product Retargeting Email or Retarget Site Visitors on the web.
public struct ECommerceStoreAutomationsAbandonedBrowse: Codable, Hashable, Sendable {
    /// Unique ID of automation parent campaign.
    public let id: String?
    /// Whether this store supports the abandonedBrowse automation.
    public let isSupported: Bool?
    /// Status of the abandonedBrowse automation.
    public let status: ECommerceStoreAutomationsAbandonedBrowseStatus?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String? = nil,
        isSupported: Bool? = nil,
        status: ECommerceStoreAutomationsAbandonedBrowseStatus? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.isSupported = isSupported
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.isSupported = try container.decodeIfPresent(Bool.self, forKey: .isSupported)
        self.status = try container.decodeIfPresent(ECommerceStoreAutomationsAbandonedBrowseStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.isSupported, forKey: .isSupported)
        try container.encodeIfPresent(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case isSupported = "is_supported"
        case status
    }
}