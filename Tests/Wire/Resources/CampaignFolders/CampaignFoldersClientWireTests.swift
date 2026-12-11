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

@Suite("CampaignFoldersClient Wire Tests") struct CampaignFoldersClientWireTests {
    @Test func list1() async throws -> Void {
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
                  "folders": [
                    {
                      "_links": [
                        {}
                      ],
                      "count": 1,
                      "id": "id",
                      "name": "name"
                    }
                  ],
                  "total_items": 1
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CampaignFolders(
            links: Optional([
                CampaignFoldersLinksItem(
                    href: Optional("href"),
                    method: Optional(CampaignFoldersLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            folders: Optional([
                CampaignFoldersFoldersItem(
                    links: Optional([
                        CampaignFoldersFoldersItemLinksItem(

                        )
                    ]),
                    count: Optional(1),
                    id: Optional("id"),
                    name: Optional("name")
                )
            ]),
            totalItems: Optional(1)
        )
        let response = try await client.campaignFolders.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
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
                  "folders": [
                    {
                      "_links": [
                        {}
                      ],
                      "count": 1,
                      "id": "id",
                      "name": "name"
                    }
                  ],
                  "total_items": 1
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CampaignFolders(
            links: Optional([
                CampaignFoldersLinksItem(
                    href: Optional("href"),
                    method: Optional(CampaignFoldersLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            folders: Optional([
                CampaignFoldersFoldersItem(
                    links: Optional([
                        CampaignFoldersFoldersItemLinksItem(

                        )
                    ]),
                    count: Optional(1),
                    id: Optional("id"),
                    name: Optional("name")
                )
            ]),
            totalItems: Optional(1)
        )
        let response = try await client.campaignFolders.create(
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func get1() async throws -> Void {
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
                  "count": 1,
                  "id": "id",
                  "name": "name"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetCampaignFoldersResponse(
            links: Optional([
                GetCampaignFoldersResponseLinksItem(
                    href: Optional("href"),
                    method: Optional(GetCampaignFoldersResponseLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            count: Optional(1),
            id: Optional("id"),
            name: Optional("name")
        )
        let response = try await client.campaignFolders.get(
            folderId: "folder_id",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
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
                  "count": 1,
                  "id": "id",
                  "name": "name"
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdateCampaignFoldersResponse(
            links: Optional([
                UpdateCampaignFoldersResponseLinksItem(
                    href: Optional("href"),
                    method: Optional(UpdateCampaignFoldersResponseLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            count: Optional(1),
            id: Optional("id"),
            name: Optional("name")
        )
        let response = try await client.campaignFolders.update(
            folderId: "folder_id",
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}