import Foundation

public struct SetMetricBaselinesRequestBaselinesItem: Codable, Hashable, Sendable {
    /// The user to set the baseline for.
    public let user: AdminUpsertedUser
    /// The UUID of the metric.
    public let metricId: String
    /// An event attribute value. The baseline is then the user's pre-Trophy total for events with that value, and counts toward achievements filtered on it. Without it, the baseline is the user's total for the metric. Set both to count toward both.
    public let eventAttribute: MetricBaselineEventAttribute?
    /// The user's pre-Trophy total for this metric, or for the event attribute value. Replaces any existing baseline for the same metric and event attribute value.
    public let value: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        user: AdminUpsertedUser,
        metricId: String,
        eventAttribute: MetricBaselineEventAttribute? = nil,
        value: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.user = user
        self.metricId = metricId
        self.eventAttribute = eventAttribute
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.user = try container.decode(AdminUpsertedUser.self, forKey: .user)
        self.metricId = try container.decode(String.self, forKey: .metricId)
        self.eventAttribute = try container.decodeIfPresent(MetricBaselineEventAttribute.self, forKey: .eventAttribute)
        self.value = try container.decode(Double.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.user, forKey: .user)
        try container.encode(self.metricId, forKey: .metricId)
        try container.encodeIfPresent(self.eventAttribute, forKey: .eventAttribute)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case user
        case metricId
        case eventAttribute
        case value
    }
}