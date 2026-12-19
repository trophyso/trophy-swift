import Foundation

public struct SetPointsTotalsRequestTotalsItem: Codable, Hashable, Sendable {
    /// The user to set the total for.
    public let user: AdminUpsertedUser
    /// The UUID of the points system.
    public let systemId: String
    /// The user's total in the points system. Replaces their current total.
    public let total: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        user: AdminUpsertedUser,
        systemId: String,
        total: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.user = user
        self.systemId = systemId
        self.total = total
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.user = try container.decode(AdminUpsertedUser.self, forKey: .user)
        self.systemId = try container.decode(String.self, forKey: .systemId)
        self.total = try container.decode(Int.self, forKey: .total)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.user, forKey: .user)
        try container.encode(self.systemId, forKey: .systemId)
        try container.encode(self.total, forKey: .total)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case user
        case systemId
        case total
    }
}