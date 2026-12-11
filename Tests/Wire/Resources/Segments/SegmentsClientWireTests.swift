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
import Testing
import Mailchimp

@Suite("SegmentsClient Wire Tests") struct SegmentsClientWireTests {
    @Test func getSegmentList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_links": [
                    {
                      "href": "href",
                      "method": "GET",
                      "rel": "rel",
                      "schema": "schema",
                      "targetSchema": "targetSchema"
                    }
                  ],
                  "next_cursor": "next_cursor",
                  "segments": [
                    {
                      "created_at": "2025-01-15T10:30:00Z",
                      "id": "0dbaba26-0003-8000-8000-000000000919",
                      "list_id": "a1b2c3d4e5",
                      "read_only": true,
                      "name": "Example Segment"
                    }
                  ],
                  "total_items": 12
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSegmentListResponse(
            links: Optional([
                GetSegmentListResponseLinksItem(
                    href: Optional("href"),
                    method: Optional(GetSegmentListResponseLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            nextCursor: Optional("next_cursor"),
            segments: Optional([
                GetSegmentListResponseSegmentsItem(
                    createdAt: Optional(try! Date("2025-01-15T10:30:00Z", strategy: .iso8601)),
                    id: Optional("0dbaba26-0003-8000-8000-000000000919"),
                    listId: Optional("a1b2c3d4e5"),
                    readOnly: Optional(true),
                    name: Optional("Example Segment")
                )
            ]),
            totalItems: Optional(12)
        )
        let response = try await client.segments.getSegmentList(
            listId: "list_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createSegment1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "created_at": "2025-01-15T10:30:00Z",
                  "definition": {
                    "key": "value"
                  },
                  "id": "0dbaba26-0003-8000-8000-000000000919",
                  "list_id": "a1b2c3d4e5",
                  "read_only": true,
                  "name": "Example Segment"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateSegmentResponse(
            createdAt: Optional(try! Date("2025-01-15T10:30:00Z", strategy: .iso8601)),
            definition: Optional([
                "key": JSONValue.string("value")
            ]),
            id: Optional("0dbaba26-0003-8000-8000-000000000919"),
            listId: Optional("a1b2c3d4e5"),
            readOnly: Optional(true),
            name: Optional("Example Segment")
        )
        let response = try await client.segments.createSegment(
            request: .init(
                definition: SegmentDefinition(
                    conditions: [
                        [
                            "field": .string("merge0"), 
                            "op": .string("contains"), 
                            "value": .array([
                                .string("yahoo.com")
                            ])
                        ]
                    ],
                    contacts: SegmentDefinitionContacts(
                        email: SegmentDefinitionContactsEmail(
                            marketing: [
                                SegmentDefinitionContactsEmailMarketingItem(
                                    sendable: true
                                )
                            ]
                        )
                    ),
                    match: .all,
                    schemaVersion: 2
                ),
                listId: "a1b2c3d4e5",
                name: "Example Segment"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSegment1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "created_at": "2025-01-15T10:30:00Z",
                  "definition": {
                    "key": "value"
                  },
                  "id": "0dbaba26-0003-8000-8000-000000000919",
                  "list_id": "a1b2c3d4e5",
                  "read_only": true,
                  "name": "Example Segment"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSegmentResponse(
            createdAt: Optional(try! Date("2025-01-15T10:30:00Z", strategy: .iso8601)),
            definition: Optional([
                "key": JSONValue.string("value")
            ]),
            id: Optional("0dbaba26-0003-8000-8000-000000000919"),
            listId: Optional("a1b2c3d4e5"),
            readOnly: Optional(true),
            name: Optional("Example Segment")
        )
        let response = try await client.segments.getSegment(
            segmentId: "segment_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateSegment1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "created_at": "2025-01-15T10:30:00Z",
                  "definition": {
                    "key": "value"
                  },
                  "id": "0dbaba26-0003-8000-8000-000000000919",
                  "list_id": "a1b2c3d4e5",
                  "read_only": true,
                  "name": "Example Segment"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdateSegmentResponse(
            createdAt: Optional(try! Date("2025-01-15T10:30:00Z", strategy: .iso8601)),
            definition: Optional([
                "key": JSONValue.string("value")
            ]),
            id: Optional("0dbaba26-0003-8000-8000-000000000919"),
            listId: Optional("a1b2c3d4e5"),
            readOnly: Optional(true),
            name: Optional("Example Segment")
        )
        let response = try await client.segments.updateSegment(
            segmentId: "segment_id",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createSegmentSnapshot1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "b1b49562-5a44-4ebd-822c-5e215f66f679",
                  "status": "pending"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateSegmentSnapshotResponse(
            id: Optional("b1b49562-5a44-4ebd-822c-5e215f66f679"),
            status: Optional(CreateSegmentSnapshotResponseStatus.pending)
        )
        let response = try await client.segments.createSegmentSnapshot(
            segmentId: "segment_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSegmentSnapshot1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "b1b49562-5a44-4ebd-822c-5e215f66f679",
                  "status": "pending"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSegmentSnapshotResponse(
            id: Optional("b1b49562-5a44-4ebd-822c-5e215f66f679"),
            status: Optional(GetSegmentSnapshotResponseStatus.pending)
        )
        let response = try await client.segments.getSegmentSnapshot(
            segmentId: "segment_id",
            snapshotId: "snapshot_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSegmentSnapshotContactIdList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "_links": [
                    {
                      "href": "href",
                      "method": "GET",
                      "rel": "rel",
                      "schema": "schema",
                      "targetSchema": "targetSchema"
                    }
                  ],
                  "members": [
                    {
                      "contact_id": "abc123def456"
                    }
                  ],
                  "next_cursor": "next_cursor",
                  "total_items": 4213
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSegmentSnapshotContactIdListResponse(
            links: Optional([
                GetSegmentSnapshotContactIdListResponseLinksItem(
                    href: Optional("href"),
                    method: Optional(GetSegmentSnapshotContactIdListResponseLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            members: Optional([
                GetSegmentSnapshotContactIdListResponseMembersItem(
                    contactId: Optional("abc123def456")
                )
            ]),
            nextCursor: Optional("next_cursor"),
            totalItems: Optional(4213)
        )
        let response = try await client.segments.getSegmentSnapshotContactIdList(
            segmentId: "segment_id",
            snapshotId: "snapshot_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSegmentCount1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "count": 4213
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSegmentCountResponse(
            count: Optional(Nullable<Int>.value(4213))
        )
        let response = try await client.segments.getSegmentCount(
            segmentId: "segment_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}