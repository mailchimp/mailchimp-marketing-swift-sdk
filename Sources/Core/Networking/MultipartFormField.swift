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

/// Represents a field in multipart form data
enum MultipartFormField {
    /// A single file field
    case file(_ file: FormFile, fieldName: Swift.String)
    /// An array of files with the same field name
    case fileArray(_ files: [FormFile], fieldName: Swift.String)
    /// A text field with JSON-encoded value (for strings, numbers, booleans, dates, etc.)
    case field(_ value: EncodableValue, fieldName: Swift.String)

    /// Create a text field from any Encodable value
    static func field<T: Swift.Encodable>(_ value: T, fieldName: Swift.String) -> MultipartFormField
    {
        return .field(.init(value), fieldName: fieldName)
    }
}
