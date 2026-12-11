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

extension Swift.Decoder {
    func decodeAdditionalProperties<
        T: Swift.Decodable, C: Swift.CaseIterable & Swift.RawRepresentable
    >(
        using codingKeysType: C.Type
    ) throws
        -> [Swift.String: T] where C.RawValue == Swift.String
    {
        return try decodeAdditionalProperties(
            knownKeys: Swift.Set(codingKeysType.allCases.map(\.rawValue)))
    }

    func decodeAdditionalProperties<T: Swift.Decodable>(knownKeys: Swift.Set<Swift.String>) throws
        -> [Swift.String: T]
    {
        let container = try container(keyedBy: StringKey.self)
        let unknownKeys = Swift.Set(container.allKeys).subtracting(
            knownKeys.map(StringKey.init(_:)))
        guard !unknownKeys.isEmpty else { return .init() }
        let keyValuePairs: [(Swift.String, T)] = try unknownKeys.compactMap { key in
            (key.stringValue, try container.decode(T.self, forKey: key))
        }
        return .init(uniqueKeysWithValues: keyValuePairs)
    }
}
