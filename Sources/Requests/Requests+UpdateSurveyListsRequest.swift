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

extension Requests {
    public struct UpdateSurveyListsRequest: Codable, Hashable, Sendable {
        /// The title of the survey.
        public let title: String?
        /// Whether responses are sent to Mailchimp Inbox.
        public let isPipedToInbox: Bool?
        /// The complete survey section list in display order. On update, sections omitted from this array are deleted. Include section id to update an existing section; omit section id to add a new section.
        public let sections: [SurveySectionRequest]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            title: String? = nil,
            isPipedToInbox: Bool? = nil,
            sections: [SurveySectionRequest]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.title = title
            self.isPipedToInbox = isPipedToInbox
            self.sections = sections
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.isPipedToInbox = try container.decodeIfPresent(Bool.self, forKey: .isPipedToInbox)
            self.sections = try container.decodeIfPresent([SurveySectionRequest].self, forKey: .sections)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeIfPresent(self.isPipedToInbox, forKey: .isPipedToInbox)
            try container.encodeIfPresent(self.sections, forKey: .sections)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case title
            case isPipedToInbox = "is_piped_to_inbox"
            case sections
        }
    }
}