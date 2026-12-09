import Foundation

extension Requests {
    public struct CompleteObjectiveRequest: Codable, Hashable, Sendable {
        /// When the user completed the objective, in ISO 8601.
        public let completedAt: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            completedAt: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.completedAt = completedAt
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.completedAt = try container.decodeIfPresent(String.self, forKey: .completedAt)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.completedAt, forKey: .completedAt)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case completedAt
        }
    }
}