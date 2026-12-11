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

struct StringKey: Swift.CodingKey, Swift.Hashable {
    var stringValue: Swift.String
    var intValue: Swift.Int? { Swift.Int(stringValue) }

    init(_ string: Swift.String) {
        self.stringValue = string
    }

    init?(stringValue: Swift.String) {
        self.stringValue = stringValue
    }

    init?(intValue: Swift.Int) {
        self.stringValue = Swift.String(intValue)
    }
}
