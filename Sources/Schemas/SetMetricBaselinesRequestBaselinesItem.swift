import Foundation

public struct SetMetricBaselinesRequestBaselinesItem: Codable, Hashable, Sendable {
    /// The user to set the baseline for.
    public let user: AdminUpsertedUser
    /// The UUID of the metric.
    public let metricId: String
    /// The user's pre-Trophy total for this metric. Replaces any existing baseline.
    public let value: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        user: AdminUpsertedUser,
        metricId: String,
        value: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.user = user
        self.metricId = metricId
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.user = try container.decode(AdminUpsertedUser.self, forKey: .user)
        self.metricId = try container.decode(String.self, forKey: .metricId)
        self.value = try container.decode(Double.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.user, forKey: .user)
        try container.encode(self.metricId, forKey: .metricId)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case user
        case metricId
        case value
    }
}