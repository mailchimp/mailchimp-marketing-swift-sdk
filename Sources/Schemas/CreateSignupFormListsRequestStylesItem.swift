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

/// Collection of Element style for List Signup Forms.
public struct CreateSignupFormListsRequestStylesItem: Codable, Hashable, Sendable {
    /// A collection of options for a selector.
    public let options: [CreateSignupFormListsRequestStylesItemOptionsItem]?
    /// A string that identifies the element selector.
    public let selector: CreateSignupFormListsRequestStylesItemSelector?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        options: [CreateSignupFormListsRequestStylesItemOptionsItem]? = nil,
        selector: CreateSignupFormListsRequestStylesItemSelector? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.options = options
        self.selector = selector
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.options = try container.decodeIfPresent([CreateSignupFormListsRequestStylesItemOptionsItem].self, forKey: .options)
        self.selector = try container.decodeIfPresent(CreateSignupFormListsRequestStylesItemSelector.self, forKey: .selector)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.options, forKey: .options)
        try container.encodeIfPresent(self.selector, forKey: .selector)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case options
        case selector
    }
}