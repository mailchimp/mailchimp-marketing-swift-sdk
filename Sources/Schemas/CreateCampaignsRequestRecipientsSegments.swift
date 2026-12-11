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

/// The target and excluded segments for the new campaign. If `segment_opts` is sent too, as when another campaign's GET recipients are copied, it must describe the target these segments give the campaign, or the request returns an error. Up to 10 segments in each list.
public struct CreateCampaignsRequestRecipientsSegments: Codable, Hashable, Sendable {
    /// Segments whose contacts are excluded. At most 10.
    public let excluded: [JSONValue]?
    /// Segments to send to. At most 10.
    public let targets: [JSONValue]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        excluded: [JSONValue]? = nil,
        targets: [JSONValue]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.excluded = excluded
        self.targets = targets
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.excluded = try container.decodeIfPresent([JSONValue].self, forKey: .excluded)
        self.targets = try container.decodeIfPresent([JSONValue].self, forKey: .targets)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.excluded, forKey: .excluded)
        try container.encodeIfPresent(self.targets, forKey: .targets)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case excluded
        case targets
    }
}