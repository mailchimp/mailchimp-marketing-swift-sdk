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

/// The segments the campaign is sent to or excludes.
public struct FacebookAdRecipientsSegments: Codable, Hashable, Sendable {
    /// Segments whose contacts are excluded from the campaign's recipients.
    public let excluded: [FacebookAdRecipientsSegmentsExcludedItem]?
    /// Segments the campaign is sent to.
    public let targets: [FacebookAdRecipientsSegmentsTargetsItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        excluded: [FacebookAdRecipientsSegmentsExcludedItem]? = nil,
        targets: [FacebookAdRecipientsSegmentsTargetsItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.excluded = excluded
        self.targets = targets
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.excluded = try container.decodeIfPresent([FacebookAdRecipientsSegmentsExcludedItem].self, forKey: .excluded)
        self.targets = try container.decodeIfPresent([FacebookAdRecipientsSegmentsTargetsItem].self, forKey: .targets)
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