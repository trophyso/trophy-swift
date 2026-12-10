import Foundation

/// A user's metric baseline.
public struct MetricBaseline: Codable, Hashable, Sendable {
    /// The ID of the user in your database.
    public let userId: String
    /// The UUID of the metric.
    public let metricId: String
    /// The baseline value set for this metric.
    public let value: Double
    /// The user's lifetime total for this metric, including the baseline.
    public let total: Double
    /// IDs of achievements completed by setting this baseline.
    public let completedAchievementIds: [String]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        userId: String,
        metricId: String,
        value: Double,
        total: Double,
        completedAchievementIds: [String],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.userId = userId
        self.metricId = metricId
        self.value = value
        self.total = total
        self.completedAchievementIds = completedAchievementIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.metricId = try container.decode(String.self, forKey: .metricId)
        self.value = try container.decode(Double.self, forKey: .value)
        self.total = try container.decode(Double.self, forKey: .total)
        self.completedAchievementIds = try container.decode([String].self, forKey: .completedAchievementIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.userId, forKey: .userId)
        try container.encode(self.metricId, forKey: .metricId)
        try container.encode(self.value, forKey: .value)
        try container.encode(self.total, forKey: .total)
        try container.encode(self.completedAchievementIds, forKey: .completedAchievementIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case userId
        case metricId
        case value
        case total
        case completedAchievementIds
    }
}