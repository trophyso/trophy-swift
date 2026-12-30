import Foundation

/// A part of the app people use, with the metrics that track it.
public struct AdminFeature: Codable, Hashable, Sendable {
    /// A unique key for the feature. A different key is a different feature.
    public let key: String
    /// The feature's name.
    public let name: String
    /// What the feature is and what users do in it.
    public let description: String
    /// IDs of the feature's metrics. A metric can be in one feature.
    public let metricIds: [String]
    /// ID of the metric that means the user used the feature, or `null` without metrics.
    public let primaryMetricId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        key: String,
        name: String,
        description: String,
        metricIds: [String],
        primaryMetricId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.key = key
        self.name = name
        self.description = description
        self.metricIds = metricIds
        self.primaryMetricId = primaryMetricId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.key = try container.decode(String.self, forKey: .key)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.metricIds = try container.decode([String].self, forKey: .metricIds)
        self.primaryMetricId = try container.decodeIfPresent(String.self, forKey: .primaryMetricId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.metricIds, forKey: .metricIds)
        try container.encodeIfPresent(self.primaryMetricId, forKey: .primaryMetricId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case key
        case name
        case description
        case metricIds
        case primaryMetricId
    }
}