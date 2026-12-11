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

/// A node in a segment definition. A node is a group or a condition. A group contains the `match` property and combines the nodes in its `conditions` array. A condition contains the `field` property and tests one contact attribute. A node cannot contain both `match` and `field`. The root node of a definition is always a group. In a request, the root group must contain `match` and `conditions`. This schema shows the properties of both node types together. Limits: A definition can contain a maximum of 100 conditions, including the conditions in `filters`. A definition can contain a maximum of 2 levels of groups. The root group is level 1. The Mailchimp segment builder uses the same group limit. If a definition is more than a limit, the API returns a 400 error. In this API version, Mailchimp does not change or remove existing fields, but Mailchimp can add new fields. Make sure that your client ignores fields that it does not know.
public struct SegmentDefinition: Codable, Hashable, Sendable {
    /// Only for groups. The nodes in the group. Each item is a condition or a group, and one array can contain both. Each item has the same properties as this node. A definition can contain a maximum of 100 conditions, including the conditions in `filters`. A definition can contain a maximum of 2 levels of groups. The root group is level 1.
    public let conditions: [[String: JSONValue]]
    /// The contacts that the segment can include, by channel and subscription status. Use this object only in the root group. If you do not include it, the segment can include all contacts on all channels: email, SMS, and WhatsApp. In a request, one entry can select more than one subscription status. For example, `{"sendable": false}` selects all statuses that cannot receive marketing on that channel. In a response, each entry selects exactly one subscription status. If you send a response object in a request, it selects the same contacts.
    public let contacts: SegmentDefinitionContacts?
    /// Only for conditions. More data for some conditions (a string or an array). Its meaning changes with the field.
    public let extra: JSONValue?
    /// Only for conditions. The contact attribute that the condition tests. The `field` property identifies a node as a condition. Each field has its own operators, values, and filters. Contact data: `merge0` (email address), `merge<N>` (merge field by `merge_id`; its operators change with its type), `language`, `gmonkey` (VIP), `rating` (1-5), `timestamp_opt` (subscription date), `info_changed`, `metadata_created` (date the contact was added), `original_signup_source`, `static_segment` (tags, by tag ID), `interests-<N>` (groups; beta), `list_email_status`, `marketing_preference` (beta), `age_gating`, `ipgeo` (predicted location; uses `location`). Messages: `email_campaign_activity` (sent, opened, clicked, bounced; filter by campaign `web_id` and time period), `email_marketing_engagement`, `sms_campaign_activity`, `sms_bounce_reason`, `sms_contact_status`, `sms_timestamp_opt`, `sms_country_code`, `whatsapp_campaign_interaction`, `whatsapp_contact_status`, `whatsapp_timestamp_opt`. E-commerce (connected store): `ecomm` (purchases; filter by date, campaign, store, product, variant, vendor, collection, total, and count), `total_spent`, `spent_avg`, `orders_count`, `ecomm_page_viewed`, `ecomm_product_viewed`, `ecomm_collection_viewed`, `ecomm_search_submitted`, `ecomm_product_added_to_cart`, `ecomm_checkout_started`, `ecomm_review_submitted`, `ecomm_back_in_stock_request`. Predictions and integrations: `predicted_clv`, `likelihood_to_purchase` (0-1000), `time_to_next_purchase`, `ecomm_churn_risk`, `clv_lifetime_value` and `clv_lifecycle` (earlier customer lifetime value fields), `age_range`, `gender`, `lead_ad`, `booking_activity`, `qbo_invoice_activity`, `qbo_sales_receipt_activity`. Events: `contact_event` (events from the Events API; filter by name, time period, and property), `custom_event_<namespace>_<event>` (with `namespace`, `event_name`, and typed `custom_event_property_*` filters). To count how many times an event occurred, use the `number_events` filter.
    public let field: String?
    /// Only for conditions. Filters that limit what the condition selects, for example the campaign and time period filters of `email_campaign_activity`. A filter can contain more filters. A filter cannot contain a group. Each filter has the same properties as a condition.
    public let filters: [[String: JSONValue]]?
    /// The geographic limits of a predicted location (`ipgeo`) condition.
    public let location: SegmentDefinitionLocation?
    /// Only for groups. How the group combines its nodes. `all` selects contacts that agree with all nodes. `any` selects contacts that agree with one or more nodes. The `match` property identifies a node as a group.
    public let match: SegmentDefinitionMatch
    /// Only for conditions. The comparison that the condition uses. Each condition and each filter must have an operator. Each field has its own operators, for example `is`, `contains`, `greater`, or `date_within`. On some fields, the operator `any` applies no limit.
    public let op: String?
    /// Reserved for later versions of this format. Use it only in the root group. The API accepts all values. Responses always show the current version, 2.
    public let schemaVersion: Int?
    /// Only for conditions. The value that the condition compares with. Its type (string, number, boolean, or array) changes with the field and the operator. For a campaign, use its `web_id` from `/campaigns`. For a tag, use its integer tag ID. Interest groups, marketing permissions, and e-commerce stores use Mailchimp's own ID values (beta). To get one of these IDs, make a segment in Mailchimp. Then read the segment through this API and copy the ID.
    public let value: JSONValue?
    /// Only for conditions. How the condition combines the items in `value`, for merge field conditions that accept more than one value. `or` selects contacts that agree with one or more items. `and` selects contacts that agree with all items.
    public let valueOp: SegmentDefinitionValueOp?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conditions: [[String: JSONValue]],
        contacts: SegmentDefinitionContacts? = nil,
        extra: JSONValue? = nil,
        field: String? = nil,
        filters: [[String: JSONValue]]? = nil,
        location: SegmentDefinitionLocation? = nil,
        match: SegmentDefinitionMatch,
        op: String? = nil,
        schemaVersion: Int? = nil,
        value: JSONValue? = nil,
        valueOp: SegmentDefinitionValueOp? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conditions = conditions
        self.contacts = contacts
        self.extra = extra
        self.field = field
        self.filters = filters
        self.location = location
        self.match = match
        self.op = op
        self.schemaVersion = schemaVersion
        self.value = value
        self.valueOp = valueOp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conditions = try container.decode([[String: JSONValue]].self, forKey: .conditions)
        self.contacts = try container.decodeIfPresent(SegmentDefinitionContacts.self, forKey: .contacts)
        self.extra = try container.decodeIfPresent(JSONValue.self, forKey: .extra)
        self.field = try container.decodeIfPresent(String.self, forKey: .field)
        self.filters = try container.decodeIfPresent([[String: JSONValue]].self, forKey: .filters)
        self.location = try container.decodeIfPresent(SegmentDefinitionLocation.self, forKey: .location)
        self.match = try container.decode(SegmentDefinitionMatch.self, forKey: .match)
        self.op = try container.decodeIfPresent(String.self, forKey: .op)
        self.schemaVersion = try container.decodeIfPresent(Int.self, forKey: .schemaVersion)
        self.value = try container.decodeIfPresent(JSONValue.self, forKey: .value)
        self.valueOp = try container.decodeIfPresent(SegmentDefinitionValueOp.self, forKey: .valueOp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.conditions, forKey: .conditions)
        try container.encodeIfPresent(self.contacts, forKey: .contacts)
        try container.encodeIfPresent(self.extra, forKey: .extra)
        try container.encodeIfPresent(self.field, forKey: .field)
        try container.encodeIfPresent(self.filters, forKey: .filters)
        try container.encodeIfPresent(self.location, forKey: .location)
        try container.encode(self.match, forKey: .match)
        try container.encodeIfPresent(self.op, forKey: .op)
        try container.encodeIfPresent(self.schemaVersion, forKey: .schemaVersion)
        try container.encodeIfPresent(self.value, forKey: .value)
        try container.encodeIfPresent(self.valueOp, forKey: .valueOp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conditions
        case contacts
        case extra
        case field
        case filters
        case location
        case match
        case op
        case schemaVersion = "schema_version"
        case value
        case valueOp = "value_op"
    }
}