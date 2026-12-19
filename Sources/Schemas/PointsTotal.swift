import Foundation

/// A user's points total.
public struct PointsTotal: Codable, Hashable, Sendable {
    /// The ID of the user in your database.
    public let userId: String
    /// The UUID of the points system.
    public let systemId: String
    /// The user's total in the points system.
    public let total: Int
    /// The points added to reach the total. Negative if the total went down.
    public let added: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        userId: String,
        systemId: String,
        total: Int,
        added: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.userId = userId
        self.systemId = systemId
        self.total = total
        self.added = added
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.systemId = try container.decode(String.self, forKey: .systemId)
        self.total = try container.decode(Int.self, forKey: .total)
        self.added = try container.decode(Int.self, forKey: .added)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.userId, forKey: .userId)
        try container.encode(self.systemId, forKey: .systemId)
        try container.encode(self.total, forKey: .total)
        try container.encode(self.added, forKey: .added)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case userId
        case systemId
        case total
        case added
    }
}