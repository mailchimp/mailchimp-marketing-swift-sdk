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

/// The contact's current status.
public enum ListSurveyQuestionAnswersReportingResponseAnswersItemContactStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case subscribed = "Subscribed"
    case unsubscribed = "Unsubscribed"
    case nonSubscribed = "Non-Subscribed"
    case cleaned = "Cleaned"
    case archived = "Archived"
}