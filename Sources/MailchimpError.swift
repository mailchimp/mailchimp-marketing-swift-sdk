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

/// High-level error type thrown by generated Swift SDKs.
///
/// Request / client-side failures are represented as dedicated cases and
/// HTTP response failures are wrapped in an `HTTPError` that classifies the status code.
public enum MailchimpError: Swift.Error {
    // MARK: - Client / transport errors

    /// The request URL could not be constructed.
    case invalidURL(Swift.String)

    /// The request body could not be encoded.
    case encodingError(Swift.Error)

    /// The response body could not be decoded.
    case decodingError(Swift.Error)

    /// The SDK received a response it could not interpret as a valid HTTP response.
    case invalidResponse

    /// An underlying networking error occurred (e.g., connection reset).
    case networkError(Swift.Error)

    /// The request timed out.
    case timeout(Swift.Error?)

    // MARK: - HTTP response errors

    /// An error HTTP response was returned by the server.
    case httpError(HTTPError)

    // MARK: - Description

    public var errorDescription: Swift.String? {
        switch self {
        case .invalidURL(let url):
            return "Invalid URL '\(url)'"
        case .encodingError(let error):
            return "Failed to encode request: \(error.localizedDescription)"
        case .decodingError(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        case .invalidResponse:
            return "Invalid response received"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .timeout(let underlying):
            if let underlying {
                return "Request timed out: \(underlying.localizedDescription)"
            } else {
                return "Request timed out"
            }
        case .httpError(let httpError):
            return httpError.localizedDescription
        }
    }
}
