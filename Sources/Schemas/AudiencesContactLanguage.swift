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

/// The contact's detected language. Empty string when no language has been detected or set.
public enum AudiencesContactLanguage: String, Codable, Hashable, CaseIterable, Sendable {
    case empty = ""
    case en
    case ar
    case af
    case be
    case bg
    case ca
    case zh
    case zhCn = "zh_CN"
    case hr
    case cs
    case da
    case nl
    case et
    case fa
    case fi
    case fr
    case frCa = "fr_CA"
    case de
    case el
    case he
    case hi
    case hu
    case `is`
    case id
    case ga
    case it
    case ja
    case km
    case ko
    case lv
    case lt
    case mt
    case ms
    case mk
    case no
    case pl
    case pt
    case ptPt = "pt_PT"
    case ro
    case ru
    case sr
    case sk
    case sl
    case es
    case esEs = "es_ES"
    case sw
    case sv
    case ta
    case th
    case tr
    case uk
    case vi
}