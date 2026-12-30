import Foundation

extension Requests {
    public struct UpdateAdminSettingsRequest: Codable, Hashable, Sendable {
        public let experimentation: UpdateAdminSettingsExperimentation?
        public let aggregationPeriod: AdminAggregationPeriod?
        public let currency: AdminCurrency?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            experimentation: UpdateAdminSettingsExperimentation? = nil,
            aggregationPeriod: AdminAggregationPeriod? = nil,
            currency: AdminCurrency? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.experimentation = experimentation
            self.aggregationPeriod = aggregationPeriod
            self.currency = currency
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.experimentation = try container.decodeIfPresent(UpdateAdminSettingsExperimentation.self, forKey: .experimentation)
            self.aggregationPeriod = try container.decodeIfPresent(AdminAggregationPeriod.self, forKey: .aggregationPeriod)
            self.currency = try container.decodeIfPresent(AdminCurrency.self, forKey: .currency)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.experimentation, forKey: .experimentation)
            try container.encodeIfPresent(self.aggregationPeriod, forKey: .aggregationPeriod)
            try container.encodeIfPresent(self.currency, forKey: .currency)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case experimentation
            case aggregationPeriod
            case currency
        }
    }
}