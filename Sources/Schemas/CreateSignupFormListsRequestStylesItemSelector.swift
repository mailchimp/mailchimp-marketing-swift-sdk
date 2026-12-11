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

/// A string that identifies the element selector.
public enum CreateSignupFormListsRequestStylesItemSelector: String, Codable, Hashable, CaseIterable, Sendable {
    case pageBackground = "page_background"
    case pageHeader = "page_header"
    case pageOuterWrapper = "page_outer_wrapper"
    case bodyBackground = "body_background"
    case bodyLinkStyle = "body_link_style"
    case formsButtons = "forms_buttons"
    case formsButtonsHovered = "forms_buttons_hovered"
    case formsFieldLabel = "forms_field_label"
    case formsFieldText = "forms_field_text"
    case formsRequired = "forms_required"
    case formsRequiredLegend = "forms_required_legend"
    case formsHelpText = "forms_help_text"
    case formsErrors = "forms_errors"
    case monkeyRewardsBadge = "monkey_rewards_badge"
}