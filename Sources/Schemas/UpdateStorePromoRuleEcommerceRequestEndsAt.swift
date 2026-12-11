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

public enum UpdateStorePromoRuleEcommerceRequestEndsAt: Codable, Hashable, Sendable {
    case updateStorePromoRuleEcommerceRequestEndsAtZero(UpdateStorePromoRuleEcommerceRequestEndsAtZero)
    case updateStorePromoRuleEcommerceRequestEndsAtOne(UpdateStorePromoRuleEcommerceRequestEndsAtOne)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(UpdateStorePromoRuleEcommerceRequestEndsAtZero.self) {
            self = .updateStorePromoRuleEcommerceRequestEndsAtZero(value)
        } else if let value = try? container.decode(UpdateStorePromoRuleEcommerceRequestEndsAtOne.self) {
            self = .updateStorePromoRuleEcommerceRequestEndsAtOne(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .updateStorePromoRuleEcommerceRequestEndsAtZero(let value):
            try container.encode(value)
        case .updateStorePromoRuleEcommerceRequestEndsAtOne(let value):
            try container.encode(value)
        }
    }
}