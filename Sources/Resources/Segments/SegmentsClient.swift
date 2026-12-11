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

public final class SegmentsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get the segments of a list. The response contains only metadata. It includes advanced segments and read-only segments that other Mailchimp tools made, for example Google Analytics segments and segments from the AI segment builder. The `read_only` property of each segment shows if you can update it.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.getSegmentList(listId: "list_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter fields: A comma-separated list of fields to return. Reference parameters of sub-objects with dot notation.
    /// - Parameter excludeFields: A comma-separated list of fields to exclude. Reference parameters of sub-objects with dot notation.
    /// - Parameter count: The number of segments to return. The default is 10. Use a whole number from 1 to 1000. If you use a different value, the API returns a 400 error. The API does not change the value.
    /// - Parameter cursor: To get the next page of segments, set `cursor` to the `next_cursor` value from the previous response. Do not make or change a cursor value. If you do, pagination can stop without notice. To get the first page, do not include `cursor`. If a response does not contain `next_cursor`, there are no more pages. If segments are created or deleted while you get the pages, the response can skip or repeat a segment.
    /// - Parameter listId: The unique ID of the list to get segments from.
    /// - Parameter sortField: The field to sort the segments by.
    /// - Parameter sortDir: The sort direction. The default is DESC. Use ASC or DESC. The value is not case-sensitive. If you use a different value, the API returns a 400 error.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSegmentList(fields: [String]? = nil, excludeFields: [String]? = nil, count: Int? = nil, cursor: String? = nil, listId: String, sortField: GetSegmentListRequestSortField? = nil, sortDir: GetSegmentListRequestSortDir? = nil, requestOptions: RequestOptions? = nil) async throws -> GetSegmentListResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/3.0/segments",
            queryParams: [
                "fields": fields.map { .stringArray($0) }, 
                "exclude_fields": excludeFields.map { .stringArray($0) }, 
                "count": count.map { .int($0) }, 
                "cursor": cursor.map { .string($0) }, 
                "list_id": .string(listId), 
                "sort_field": sortField.map { .string($0.rawValue) }, 
                "sort_dir": sortDir.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: GetSegmentListResponse.self
        )
    }

    /// Create an advanced segment from a segment definition. The account's plan must include advanced segmentation. If it does not, the API returns a 403 error.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.createSegment(request: .init(
    ///         definition: SegmentDefinition(
    ///             conditions: [
    ///                 [
    ///                     "field": .string("merge0"), 
    ///                     "op": .string("contains"), 
    ///                     "value": .array([
    ///                         .string("yahoo.com")
    ///                     ])
    ///                 ]
    ///             ],
    ///             contacts: SegmentDefinitionContacts(
    ///                 email: SegmentDefinitionContactsEmail(
    ///                     marketing: [
    ///                         SegmentDefinitionContactsEmailMarketingItem(
    ///                             sendable: true
    ///                         )
    ///                     ]
    ///                 )
    ///             ),
    ///             match: .all,
    ///             schemaVersion: 2
    ///         ),
    ///         listId: "a1b2c3d4e5",
    ///         name: "Example Segment"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createSegment(request: Requests.CreateSegmentRequest, requestOptions: RequestOptions? = nil) async throws -> CreateSegmentResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/3.0/segments",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateSegmentResponse.self
        )
    }

    /// Get the metadata of a segment. If the segment is not read-only, the response also contains its definition. Read-only segments do not have a definition.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.getSegment(segmentId: "segment_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter fields: A comma-separated list of fields to return. Reference parameters of sub-objects with dot notation.
    /// - Parameter excludeFields: A comma-separated list of fields to exclude. Reference parameters of sub-objects with dot notation.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSegment(segmentId: String, fields: [String]? = nil, excludeFields: [String]? = nil, requestOptions: RequestOptions? = nil) async throws -> GetSegmentResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/3.0/segments/\(segmentId)",
            queryParams: [
                "fields": fields.map { .stringArray($0) }, 
                "exclude_fields": excludeFields.map { .stringArray($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetSegmentResponse.self
        )
    }

    /// Delete an advanced segment. You cannot delete a read-only segment.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.deleteSegment(segmentId: "segment_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteSegment(segmentId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/3.0/segments/\(segmentId)",
            requestOptions: requestOptions
        )
    }

    /// Update the name, the definition, or both of an advanced segment. You cannot update a read-only segment. The account's plan must include advanced segmentation. If it does not, the API returns a 403 error. You cannot change `list_id` or `read_only`. If a request includes one of them, the API returns a 400 error.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.updateSegment(
    ///         segmentId: "segment_id",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateSegment(segmentId: String, request: Requests.UpdateSegmentRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateSegmentResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/3.0/segments/\(segmentId)",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateSegmentResponse.self
        )
    }

    /// Start a snapshot of the members of a segment. The API makes the snapshot in the background. Use Get Segment Snapshot to see its status. To snapshot an advanced segment, the account's plan must include advanced segmentation. If it does not, the API returns a 403 error. Other types of segment do not need advanced segmentation.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.createSegmentSnapshot(segmentId: "segment_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createSegmentSnapshot(segmentId: String, requestOptions: RequestOptions? = nil) async throws -> CreateSegmentSnapshotResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/3.0/segments/\(segmentId)/snapshots",
            requestOptions: requestOptions,
            responseType: CreateSegmentSnapshotResponse.self
        )
    }

    /// Get the status of a segment snapshot.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.getSegmentSnapshot(
    ///         segmentId: "segment_id",
    ///         snapshotId: "snapshot_id"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter snapshotId: The unique id for the snapshot.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSegmentSnapshot(segmentId: String, snapshotId: String, requestOptions: RequestOptions? = nil) async throws -> GetSegmentSnapshotResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/3.0/segments/\(segmentId)/snapshots/\(snapshotId)",
            requestOptions: requestOptions,
            responseType: GetSegmentSnapshotResponse.self
        )
    }

    /// Get the contact IDs of the members in a segment snapshot, one page at a time.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.getSegmentSnapshotContactIdList(
    ///         segmentId: "segment_id",
    ///         snapshotId: "snapshot_id"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter snapshotId: The unique id for the snapshot.
    /// - Parameter fields: A comma-separated list of fields to return. Reference parameters of sub-objects with dot notation.
    /// - Parameter excludeFields: A comma-separated list of fields to exclude. Reference parameters of sub-objects with dot notation.
    /// - Parameter count: The number of records to return. Default value is 10. Maximum value is 1000
    /// - Parameter limit: The number of members to return in one page. The default is 1000. The maximum is 100000.
    /// - Parameter cursor: Paginate through a collection of records by setting the `cursor` parameter to a `next_cursor` attribute returned by a previous request. Default value fetches the first "page" of results.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSegmentSnapshotContactIdList(segmentId: String, snapshotId: String, fields: [String]? = nil, excludeFields: [String]? = nil, count: Int? = nil, limit: Int? = nil, cursor: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetSegmentSnapshotContactIdListResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/3.0/segments/\(segmentId)/snapshots/\(snapshotId)/members",
            queryParams: [
                "fields": fields.map { .stringArray($0) }, 
                "exclude_fields": excludeFields.map { .stringArray($0) }, 
                "count": count.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "cursor": cursor.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetSegmentSnapshotContactIdListResponse.self
        )
    }

    /// Get the current number of members in a segment. If there is no recent count, the API calculates a new count. The request waits until the count is complete.
    ///
    /// ```swift
    /// import Foundation
    /// import Mailchimp
    ///
    /// private func main() async throws {
    ///     let client = MailchimpClient(token: "<token>")
    ///
    ///     _ = try await client.segments.getSegmentCount(segmentId: "segment_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter segmentId: The unique id for the segment.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSegmentCount(segmentId: String, requestOptions: RequestOptions? = nil) async throws -> GetSegmentCountResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/3.0/segments/\(segmentId)/count",
            requestOptions: requestOptions,
            responseType: GetSegmentCountResponse.self
        )
    }
}