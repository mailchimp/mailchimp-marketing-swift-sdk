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

/// Represents a file with its data and optional metadata for multipart uploads
public struct FormFile {
    /// The file data
    public let data: Foundation.Data
    /// Optional filename
    public let filename: Swift.String?

    public init(data: Foundation.Data, filename: Swift.String? = nil) {
        self.data = data
        self.filename = filename
    }
}

// MARK: - Convenience Initializers

extension FormFile {
    /// Create a FormFile from raw Data with no metadata
    /// - Parameter data: The file data
    public static func data(_ data: Foundation.Data) -> FormFile {
        return FormFile(data: data)
    }

    /// Create a FormFile from Data with a filename
    /// - Parameters:
    ///   - data: The file data
    ///   - filename: The filename
    public static func named(_ data: Foundation.Data, filename: Swift.String) -> FormFile {
        return FormFile(data: data, filename: filename)
    }
}
