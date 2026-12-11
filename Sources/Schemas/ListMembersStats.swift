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

/// Open and click rates for this subscriber.
public struct ListMembersStats: Codable, Hashable, Sendable {
    /// A subscriber's average clickthrough rate.
    public let avgClickRate: Double?
    /// A subscriber's average open rate.
    public let avgOpenRate: Double?
    /// Ecommerce stats for the list member if the list is attached to a store.
    public let ecommerceData: ListMembersStatsEcommerceData?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        avgClickRate: Double? = nil,
        avgOpenRate: Double? = nil,
        ecommerceData: ListMembersStatsEcommerceData? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.avgClickRate = avgClickRate
        self.avgOpenRate = avgOpenRate
        self.ecommerceData = ecommerceData
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.avgClickRate = try container.decodeIfPresent(Double.self, forKey: .avgClickRate)
        self.avgOpenRate = try container.decodeIfPresent(Double.self, forKey: .avgOpenRate)
        self.ecommerceData = try container.decodeIfPresent(ListMembersStatsEcommerceData.self, forKey: .ecommerceData)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.avgClickRate, forKey: .avgClickRate)
        try container.encodeIfPresent(self.avgOpenRate, forKey: .avgOpenRate)
        try container.encodeIfPresent(self.ecommerceData, forKey: .ecommerceData)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case avgClickRate = "avg_click_rate"
        case avgOpenRate = "avg_open_rate"
        case ecommerceData = "ecommerce_data"
    }
}