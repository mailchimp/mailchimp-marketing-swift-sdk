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

/// The predicted age to segment.
public enum SegmentTypeItemPredictedAgeValue: String, Codable, Hashable, CaseIterable, Sendable {
    case eighteen24 = "18-24"
    case twentyFive34 = "25-34"
    case thirtyFive44 = "35-44"
    case fortyFive54 = "45-54"
    case fiftyFive64 = "55-64"
    case sixtyFive = "65+"
}