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

public struct SegmentDefinitionContactsEmail: Codable, Hashable, Sendable {
    /// The marketing subscription statuses that the segment includes on this channel. Each entry selects one or more statuses. The segment includes the contacts of all entries.
    public let marketing: [SegmentDefinitionContactsEmailMarketingItem]?
    /// The transactional email statuses that the segment includes. This is an array, the same as `marketing`. Only one entry has an effect.
    public let transactional: [SegmentDefinitionContactsEmailTransactionalItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        marketing: [SegmentDefinitionContactsEmailMarketingItem]? = nil,
        transactional: [SegmentDefinitionContactsEmailTransactionalItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.marketing = marketing
        self.transactional = transactional
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.marketing = try container.decodeIfPresent([SegmentDefinitionContactsEmailMarketingItem].self, forKey: .marketing)
        self.transactional = try container.decodeIfPresent([SegmentDefinitionContactsEmailTransactionalItem].self, forKey: .transactional)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.marketing, forKey: .marketing)
        try container.encodeIfPresent(self.transactional, forKey: .transactional)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case marketing
        case transactional
    }
}