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

@Suite("SearchMembersClient Wire Tests") struct SearchMembersClientWireTests {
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
                  "exact_matches": {
                    "members": [
                      {
                        "stats": {
                          "ecommerce_data": {
                            "currency_code": "USD"
                          }
                        }
                      }
                    ],
                    "total_items": 1
                  },
                  "full_search": {
                    "members": [
                      {
                        "stats": {
                          "ecommerce_data": {
                            "currency_code": "USD"
                          }
                        }
                      }
                    ],
                    "total_items": 1
                  }
                }
                """#.utf8
            )
        )
        let client = MailchimpClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListSearchMembersResponse(
            links: Optional([
                ListSearchMembersResponseLinksItem(
                    href: Optional("href"),
                    method: Optional(ListSearchMembersResponseLinksItemMethod.get),
                    rel: Optional("rel"),
                    schema: Optional("schema"),
                    targetSchema: Optional("targetSchema")
                )
            ]),
            exactMatches: Optional(ListSearchMembersResponseExactMatches(
                members: Optional([
                    ListMembers(
                        stats: Optional(ListMembersStats(
                            ecommerceData: Optional(ListMembersStatsEcommerceData(
                                currencyCode: Optional("USD")
                            ))
                        ))
                    )
                ]),
                totalItems: Optional(1)
            )),
            fullSearch: Optional(ListSearchMembersResponseFullSearch(
                members: Optional([
                    ListMembers(
                        stats: Optional(ListMembersStats(
                            ecommerceData: Optional(ListMembersStatsEcommerceData(
                                currencyCode: Optional("USD")
                            ))
                        ))
                    )
                ]),
                totalItems: Optional(1)
            ))
        )
        let response = try await client.searchMembers.list(
            query: "query",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}