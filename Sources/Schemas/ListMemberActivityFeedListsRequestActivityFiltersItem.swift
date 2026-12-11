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

public enum ListMemberActivityFeedListsRequestActivityFiltersItem: String, Codable, Hashable, CaseIterable, Sendable {
    case bounce
    case click
    case conversation
    case ecommerceSignup = "ecommerce_signup"
    case event
    case webEngagement = "web_engagement"
    case genericSignup = "generic_signup"
    case landingPageSignup = "landing_page_signup"
    case marketingPermission = "marketing_permission"
    case note
    case open
    case order
    case postcardSent = "postcard_sent"
    case sent
    case signup
    case squatterSignup = "squatter_signup"
    case unsub
    case websiteSignup = "website_signup"
    case surveyResponse = "survey_response"
    case smsBulkSent = "sms_bulk_sent"
    case inboxThread = "inbox_thread"
    case qboPaymentLink = "qbo_payment_link"
    case videoCallTranscripts = "video_call_transcripts"
    case whatsappBulkSent = "whatsapp_bulk_sent"
    case whatsappDelivered = "whatsapp_delivered"
}