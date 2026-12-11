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

/// Protocol for types that can be converted to multipart form data
protocol MultipartFormDataConvertible {
    /// The multipart fields that represent this request
    var multipartFormFields: [MultipartFormField] { get }
}

extension MultipartFormDataConvertible {
    /// Converts this request to multipart form data
    func asMultipartFormData() -> MultipartFormData {
        let multipartData = MultipartFormData()
        let jsonEncoder = Serde.jsonEncoder

        for field in multipartFormFields {
            switch field {
            case .file(let file, let fieldName):
                multipartData.appendFile(file.data, withName: fieldName, fileName: file.filename)
            case .fileArray(let files, let fieldName):
                for file in files {
                    multipartData.appendFile(
                        file.data,
                        withName: fieldName,
                        fileName: file.filename
                    )
                }
            case .field(let encodableValue, let fieldName):
                do {
                    let encodedData = try jsonEncoder.encode(value: encodableValue)
                    if let encodedString = Swift.String(data: encodedData, encoding: .utf8) {
                        multipartData.appendField(encodedString, withName: fieldName)
                    }
                } catch {
                    // Fallback - this should rarely happen with well-formed Encodable types
                    multipartData.appendField("", withName: fieldName)
                }
            }
        }

        return multipartData
    }
}
