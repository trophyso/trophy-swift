import Foundation

extension Requests {
    public struct SetPointsTotalsRequest: Codable, Hashable, Sendable {
        /// Totals to set. Maximum 100 per request.
        public let totals: [SetPointsTotalsRequestTotalsItem]
        /// Send points webhooks for the changes. Defaults to false.
        public let notify: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            totals: [SetPointsTotalsRequestTotalsItem],
            notify: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.totals = totals
            self.notify = notify
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.totals = try container.decode([SetPointsTotalsRequestTotalsItem].self, forKey: .totals)
            self.notify = try container.decodeIfPresent(Bool.self, forKey: .notify)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.totals, forKey: .totals)
            try container.encodeIfPresent(self.notify, forKey: .notify)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case totals
            case notify
        }
    }
}