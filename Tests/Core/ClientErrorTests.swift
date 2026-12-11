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

import Mailchimp
import Foundation
import Testing

@Suite("Client Error & HTTP Error Tests") struct ClientErrorTests {
    // MARK: - 4xx client errors

    @Test func testClientErrorFor400BadRequest() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 400,
            headers: ["Content-Type": "application/json"],
            body: Foundation.Data(#"{"message":"Bad request"}"#.utf8)
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 400)
            try #require(httpError.kind == .client)
            try #require(httpError.body?.message == "Bad request")
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }

    @Test func testClientErrorFor404NotFound() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 404,
            headers: ["Content-Type": "application/json"],
            body: Foundation.Data(#"{"message":"Not found"}"#.utf8)
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 404)
            try #require(httpError.kind == .notFound)
            try #require(httpError.body?.message == "Not found")
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }

    @Test func testClientErrorFor422ValidationError() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 422,
            headers: ["Content-Type": "application/json"],
            body: Foundation.Data(#"{"message":"Validation failed"}"#.utf8)
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 422)
            try #require(httpError.kind == .validation)
            try #require(httpError.body?.message == "Validation failed")
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }

    // MARK: - 5xx server errors

    @Test func testClientErrorFor500ServerError() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 500,
            headers: ["Content-Type": "application/json"],
            body: Foundation.Data(#"{"message":"Internal error"}"#.utf8)
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 500)
            try #require(httpError.kind == .server)
            try #require(httpError.body?.message == "Internal error")
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }

    @Test func testClientErrorFor503ServiceUnavailable() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 503,
            headers: ["Content-Type": "application/json"],
            body: Foundation.Data(#"{"message":"Unavailable"}"#.utf8)
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 503)
            try #require(httpError.kind == .serviceUnavailable)
            try #require(httpError.body?.message == "Unavailable")
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }

    // MARK: - 3xx redirect & plain-text bodies

    @Test func testClientErrorFor302RedirectNoBody() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 302,
            headers: ["Location": "https://example.com"],
            body: Foundation.Data()
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 302)
            try #require(httpError.kind == .redirect)
            try #require(httpError.body == nil)
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }

    @Test func testClientErrorPlainTextBodyIsDecoded() async throws {
        let stub = HTTPStub()
        stub.setResponse(
            statusCode: 500,
            headers: ["Content-Type": "text/plain"],
            body: Foundation.Data("Plain text error".utf8)
        )

        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )

        do {
            _ = try await client.root.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))

            Issue.record("Expected error to be thrown")
        } catch let error as MailchimpError {
            guard case .httpError(let httpError) = error else {
                Issue.record("Expected MailchimpError.httpError, got \(error)")
                return
            }
            try #require(httpError.statusCode == 500)
            try #require(httpError.kind == .server)
            try #require(httpError.body?.message == "Plain text error")
        } catch {
            Issue.record("Expected MailchimpError, got \(error)")
        }
    }
}

