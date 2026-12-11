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

/// Segment by average spent total, number of orders, total number of products purchased, or average number of products per order.
public enum SegmentTypeItemEcommNumberField: String, Codable, Hashable, CaseIterable, Sendable {
    case ecommSpentAvg = "ecomm_spent_avg"
    case ecommOrders = "ecomm_orders"
    case ecommProdAll = "ecomm_prod_all"
    case ecommAvgOrd = "ecomm_avg_ord"
}