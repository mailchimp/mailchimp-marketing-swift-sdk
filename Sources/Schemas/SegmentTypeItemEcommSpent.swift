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

/// Segment by amount spent on a single order or across all orders.
public struct SegmentTypeItemEcommSpent: Codable, Hashable, Sendable {
    /// Segment by amount spent on a single order or across all orders.
    public let field: SegmentTypeItemEcommSpentField?
    /// Members who have spent 'more' or 'less' than then specified value.
    public let op: SegmentTypeItemEcommSpentOp?
    public let value: SegmentTypeItemEcommSpentValue?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        field: SegmentTypeItemEcommSpentField? = nil,
        op: SegmentTypeItemEcommSpentOp? = nil,
        value: SegmentTypeItemEcommSpentValue? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.field = field
        self.op = op
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.field = try container.decodeIfPresent(SegmentTypeItemEcommSpentField.self, forKey: .field)
        self.op = try container.decodeIfPresent(SegmentTypeItemEcommSpentOp.self, forKey: .op)
        self.value = try container.decodeIfPresent(SegmentTypeItemEcommSpentValue.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.field, forKey: .field)
        try container.encodeIfPresent(self.op, forKey: .op)
        try container.encodeIfPresent(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case field
        case op
        case value
    }
}