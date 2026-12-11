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

public struct SegmentDefinitionContactsWhatsappMarketingItem: Codable, Hashable, Sendable {
    /// Selects a subset of the contacts that cannot receive marketing. `confirmed`, or no value, selects all of these contacts. `denied` selects only the contacts that unsubscribed. `unknown` selects only the contacts that never subscribed. On email, these are the contacts that can receive only transactional email. If `sendable` is true, the only permitted value is `confirmed`. Do not use `consent` with `reason`. If a request breaks one of these rules, the API returns a 400 error. On email, `denied` also selects the contacts that an account admin unsubscribed.
    public let consent: SegmentDefinitionContactsWhatsappMarketingItemConsent?
    /// Selects the contacts that Mailchimp removed because of delivery problems (cleaned contacts). Use it only on email, and only when `sendable` is false. Do not use it with `consent`. If a request breaks one of these rules, the API returns a 400 error.
    public let reason: SegmentDefinitionContactsWhatsappMarketingItemReason?
    /// Shows if the contacts can receive marketing on this channel now. Use it with `consent` and `reason` to select subscription statuses.
    public let sendable: Bool
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        consent: SegmentDefinitionContactsWhatsappMarketingItemConsent? = nil,
        reason: SegmentDefinitionContactsWhatsappMarketingItemReason? = nil,
        sendable: Bool,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.consent = consent
        self.reason = reason
        self.sendable = sendable
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.consent = try container.decodeIfPresent(SegmentDefinitionContactsWhatsappMarketingItemConsent.self, forKey: .consent)
        self.reason = try container.decodeIfPresent(SegmentDefinitionContactsWhatsappMarketingItemReason.self, forKey: .reason)
        self.sendable = try container.decode(Bool.self, forKey: .sendable)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.consent, forKey: .consent)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encode(self.sendable, forKey: .sendable)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case consent
        case reason
        case sendable
    }
}