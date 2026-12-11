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

/// A contact's current consent status for email marketing communications. See the [Audiences (BETA) documentation](https://mailchimp.com/developer/marketing/docs/audiences-introduction) to learn about supported values.
public struct PatchAudienceContactRequestEmailChannelMarketingConsent: Codable, Hashable, Sendable {
    /// The source from which the parent's entity was created.
    public let source: PatchAudienceContactRequestEmailChannelMarketingConsentSource?
    public let status: PatchAudienceContactRequestEmailChannelMarketingConsentStatus?
    /// The ISO 8601 timestamp when the email marketing consent state was recorded; accepted and returned only when status is `confirmed` or `consented`; defaults to the current time if omitted; ignored if older than an existing stored timestamp (staleness guard).
    public let capturedAt: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        source: PatchAudienceContactRequestEmailChannelMarketingConsentSource? = nil,
        status: PatchAudienceContactRequestEmailChannelMarketingConsentStatus? = nil,
        capturedAt: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.source = source
        self.status = status
        self.capturedAt = capturedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.source = try container.decodeIfPresent(PatchAudienceContactRequestEmailChannelMarketingConsentSource.self, forKey: .source)
        self.status = try container.decodeIfPresent(PatchAudienceContactRequestEmailChannelMarketingConsentStatus.self, forKey: .status)
        self.capturedAt = try container.decodeIfPresent(Date.self, forKey: .capturedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.source, forKey: .source)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.capturedAt, forKey: .capturedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case source
        case status
        case capturedAt = "captured_at"
    }
}