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

enum QueryParameter {
    case string(Swift.String)
    case bool(Swift.Bool)
    case int(Swift.Int)
    case uint(Swift.UInt)
    case uint64(Swift.UInt64)
    case int64(Swift.Int64)
    case float(Swift.Float)
    case double(Swift.Double)
    case date(Foundation.Date)
    case calendarDate(CalendarDate)
    case stringArray([Swift.String])
    case uuid(Foundation.UUID)
    case unknown(Any)

    func toString() -> Swift.String {
        switch self {
        case .string(let value):
            return value
        case .bool(let value):
            return value ? "true" : "false"
        case .int(let value):
            return Swift.String(value)
        case .uint(let value):
            return Swift.String(value)
        case .uint64(let value):
            return Swift.String(value)
        case .int64(let value):
            return Swift.String(value)
        case .float(let value):
            return Swift.String(value)
        case .double(let value):
            return Swift.String(value)
        case .date(let value):
            return value.ISO8601Format()
        case .calendarDate(let value):
            return value.description
        case .stringArray(let values):
            return values.joined(separator: ",")
        case .uuid(let value):
            return value.uuidString
        case .unknown:
            return ""
        }
    }
}
