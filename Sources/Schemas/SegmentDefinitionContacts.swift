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

/// The contacts that the segment can include, by channel and subscription status. Use this object only in the root group. If you do not include it, the segment can include all contacts on all channels: email, SMS, and WhatsApp. In a request, one entry can select more than one subscription status. For example, `{"sendable": false}` selects all statuses that cannot receive marketing on that channel. In a response, each entry selects exactly one subscription status. If you send a response object in a request, it selects the same contacts.
public struct SegmentDefinitionContacts: Codable, Hashable, Sendable {
    public let email: SegmentDefinitionContactsEmail?
    public let sms: SegmentDefinitionContactsSms?
    public let whatsapp: SegmentDefinitionContactsWhatsapp?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        email: SegmentDefinitionContactsEmail? = nil,
        sms: SegmentDefinitionContactsSms? = nil,
        whatsapp: SegmentDefinitionContactsWhatsapp? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.email = email
        self.sms = sms
        self.whatsapp = whatsapp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.email = try container.decodeIfPresent(SegmentDefinitionContactsEmail.self, forKey: .email)
        self.sms = try container.decodeIfPresent(SegmentDefinitionContactsSms.self, forKey: .sms)
        self.whatsapp = try container.decodeIfPresent(SegmentDefinitionContactsWhatsapp.self, forKey: .whatsapp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.sms, forKey: .sms)
        try container.encodeIfPresent(self.whatsapp, forKey: .whatsapp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case email
        case sms
        case whatsapp
    }
}