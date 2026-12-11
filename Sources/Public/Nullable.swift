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

/// Represents a value that can be either a concrete value or explicit `null`, distinguishing between null and missing fields in JSON.
public enum Nullable<Wrapped>: Swift.Codable, Swift.Hashable, Swift.Sendable
where Wrapped: Swift.Codable & Swift.Hashable & Swift.Sendable {
    case value(Wrapped)
    case null

    public init(from decoder: Swift.Decoder) throws {
        let container = try decoder.singleValueContainer()

        if container.decodeNil() {
            self = .null
        } else {
            let wrappedValue = try container.decode(Wrapped.self)
            self = .value(wrappedValue)
        }
    }

    public func encode(to encoder: Swift.Encoder) throws {
        var container = encoder.singleValueContainer()

        switch self {
        case .value(let wrapped):
            try container.encode(wrapped)
        case .null:
            try container.encodeNil()
        }
    }

    /// Returns the wrapped value if present, otherwise nil
    public var wrappedValue: Wrapped? {
        switch self {
        case .value(let wrapped):
            return wrapped
        case .null:
            return nil
        }
    }

    /// Returns true if this contains an explicit null value
    public var isNull: Swift.Bool {
        switch self {
        case .value(_):
            return false
        case .null:
            return true
        }
    }

    /// Convenience initializer from optional value
    public init(_ value: Wrapped?) {
        if let value = value {
            self = .value(value)
        } else {
            self = .null
        }
    }
}
