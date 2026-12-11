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

extension Swift.KeyedEncodingContainer {
    /// Encodes a Nullable<T>? value, properly handling missing vs null vs value
    /// Use this for `Optional<Nullable<T>>` fields
    public mutating func encodeNullableIfPresent<T>(
        _ value: Nullable<T>?, forKey key: Swift.KeyedEncodingContainer<K>.Key
    ) throws where T: Swift.Encodable {
        switch value {
        case nil:
            // Don't encode the key at all - field is missing
            break
        case .some(.null):
            try encodeNil(forKey: key)
        case .some(.value(let wrapped)):
            try encode(wrapped, forKey: key)
        }
    }
}
