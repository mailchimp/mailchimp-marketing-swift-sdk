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

/// Which campaign resend shortcut to use. Default is `to_non_openers`.
public enum CreateActionCreateResendCampaignsRequestShortcutType: String, Codable, Hashable, CaseIterable, Sendable {
    case toNonOpeners = "to_non_openers"
    case toNewSubscribers = "to_new_subscribers"
    case toNonClickers = "to_non_clickers"
    case toNonPurchasers = "to_non_purchasers"
}