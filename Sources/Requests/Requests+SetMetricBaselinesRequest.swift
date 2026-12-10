import Foundation

extension Requests {
    public struct SetMetricBaselinesRequest: Codable, Hashable, Sendable {
        /// Baselines to set. Maximum 100 per request.
        public let baselines: [SetMetricBaselinesRequestBaselinesItem]
        /// Send achievement emails, push notifications, and webhooks for any achievements completed. Defaults to false.
        public let notify: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            baselines: [SetMetricBaselinesRequestBaselinesItem],
            notify: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.baselines = baselines
            self.notify = notify
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.baselines = try container.decode([SetMetricBaselinesRequestBaselinesItem].self, forKey: .baselines)
            self.notify = try container.decodeIfPresent(Bool.self, forKey: .notify)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.baselines, forKey: .baselines)
            try container.encodeIfPresent(self.notify, forKey: .notify)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case baselines
            case notify
        }
    }
}