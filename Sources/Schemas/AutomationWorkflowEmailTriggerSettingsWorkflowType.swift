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

/// The type of Automation workflow.
public enum AutomationWorkflowEmailTriggerSettingsWorkflowType: String, Codable, Hashable, CaseIterable, Sendable {
    case abandonedBrowse
    case abandonedCart
    case api
    case bestCustomers
    case categoryFollowup
    case dateAdded
    case emailFollowup
    case emailSeries
    case groupAdd
    case groupRemove
    case mandrill
    case productFollowup
    case purchaseFollowup
    case recurringEvent
    case specialEvent
    case visitUrl
    case welcomeSeries
}