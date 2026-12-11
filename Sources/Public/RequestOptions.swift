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

/// Options for customizing an individual API request.
///
/// Use this struct to override or supplement client-wide configuration for a single request.
public struct RequestOptions {
    /// The API key to use for this request, overriding the client-wide API key if provided.
    let apiKey: Swift.String?

    /// The token to use for this request, overriding the client-wide token if provided.
    let token: Swift.String?

    /// The number of seconds to await an API call before timing out. If `nil`, uses the client or system default.
    let timeout: Swift.Int?

    /// The number of times to retry a failed API call. If `nil`, uses the client or system default.
    let maxRetries: Swift.Int?

    /// Additional HTTP headers to include with this request. These can override or supplement client-wide headers.
    let additionalHeaders: [Swift.String: Swift.String]?

    /// Additional query parameters to include in the request URL. These are merged with any parameters generated from the request model.
    let additionalQueryParameters: [Swift.String: Swift.String]?

    /// Additional string-valued properties to merge into the JSON request body, keyed by their wire-format (JSON) names.
    ///
    /// Values are sent as JSON strings. Use `additionalBodyProperties` to send other JSON values (booleans, numbers, arrays, objects, or `null`).
    /// See `additionalBodyProperties` for how these properties are merged into the request body.
    let additionalBodyParameters: [Swift.String: Swift.String]?

    /// Additional properties to merge into the JSON request body, keyed by their wire-format (JSON) names.
    ///
    /// Values are merged after the request model is serialized and take precedence over generated fields with the same key,
    /// as well as over `additionalBodyParameters` entries with the same key.
    /// If the endpoint has no request body, a JSON object body is created from these properties, except for GET and HEAD
    /// requests, which are sent without a body.
    /// Bodies that do not serialize to a JSON object (e.g. arrays), multipart form data, and raw `Data` bodies are left unchanged.
    let additionalBodyProperties: [Swift.String: JSONValue]?

    public init(
        apiKey: Swift.String? = nil,
        token: Swift.String? = nil,
        timeout: Swift.Int? = nil,
        maxRetries: Swift.Int? = nil,
        additionalHeaders: [Swift.String: Swift.String]? = nil,
        additionalQueryParameters: [Swift.String: Swift.String]? = nil,
        additionalBodyParameters: [Swift.String: Swift.String]? = nil,
        additionalBodyProperties: [Swift.String: JSONValue]? = nil
    ) {
        self.apiKey = apiKey
        self.token = token
        self.timeout = timeout
        self.maxRetries = maxRetries
        self.additionalHeaders = additionalHeaders
        self.additionalQueryParameters = additionalQueryParameters
        self.additionalBodyParameters = additionalBodyParameters
        self.additionalBodyProperties = additionalBodyProperties
    }
}
