import Foundation

public struct ObjectiveCompletionResponse: Codable, Hashable, Sendable {
    /// The objective's key.
    public let key: String
    /// The objective's name.
    public let name: String
    /// When the user completed the objective.
    public let completedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        key: String,
        name: String,
        completedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.key = key
        self.name = name
        self.completedAt = completedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.key = try container.decode(String.self, forKey: .key)
        self.name = try container.decode(String.self, forKey: .name)
        self.completedAt = try container.decode(Date.self, forKey: .completedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.completedAt, forKey: .completedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case key
        case name
        case completedAt
    }
}