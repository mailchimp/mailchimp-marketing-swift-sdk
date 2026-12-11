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

/// The tracking settings applied to this landing page.
public struct UpdateLandingPagesRequestTracking: Codable, Hashable, Sendable {
    /// Google offers restricted data processing in connection with the California Consumer Privacy Act (CCPA) to restrict how Google uses certain identifiers and other data processed in the provision of its services. You can learn more about Google's restricted data processing within Google Ads [here](https://privacy.google.com/businesses/rdp/).
    public let enableRestrictedDataProcessing: Bool?
    /// Use cookies to track unique visitors and calculate overall conversion rate. Learn more [here](https://mailchimp.com/help/use-track-mailchimp/).
    public let trackWithMailchimp: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enableRestrictedDataProcessing: Bool? = nil,
        trackWithMailchimp: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enableRestrictedDataProcessing = enableRestrictedDataProcessing
        self.trackWithMailchimp = trackWithMailchimp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enableRestrictedDataProcessing = try container.decodeIfPresent(Bool.self, forKey: .enableRestrictedDataProcessing)
        self.trackWithMailchimp = try container.decodeIfPresent(Bool.self, forKey: .trackWithMailchimp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.enableRestrictedDataProcessing, forKey: .enableRestrictedDataProcessing)
        try container.encodeIfPresent(self.trackWithMailchimp, forKey: .trackWithMailchimp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enableRestrictedDataProcessing = "enable_restricted_data_processing"
        case trackWithMailchimp = "track_with_mailchimp"
    }
}