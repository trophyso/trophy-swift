import Foundation

/// Changes to a plan. Fields you leave out don't change.
public struct UpdatePlanRequestItem: Codable, Hashable, Sendable {
    /// The plan's ID.
    public let id: String
    /// The new name.
    public let name: String?
    /// The new price, or `null` to clear the price.
    public let price: Double?
    /// The new interval, which resets `intervalCount` to 1 unless you send one. `null` makes the usual price one-time.
    public let interval: AdminPlanInterval?
    /// The new interval count. Needs an interval.
    public let intervalCount: Int?
    /// The new worth (LTV).
    public let worth: Double?
    /// Replaces the plan's attached entitlements with these entitlement IDs. Leave out to keep existing attachments; pass `[]` to clear them.
    public let entitlementIds: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        name: String? = nil,
        price: Double? = nil,
        interval: AdminPlanInterval? = nil,
        intervalCount: Int? = nil,
        worth: Double? = nil,
        entitlementIds: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.price = price
        self.interval = interval
        self.intervalCount = intervalCount
        self.worth = worth
        self.entitlementIds = entitlementIds
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.interval = try container.decodeIfPresent(AdminPlanInterval.self, forKey: .interval)
        self.intervalCount = try container.decodeIfPresent(Int.self, forKey: .intervalCount)
        self.worth = try container.decodeIfPresent(Double.self, forKey: .worth)
        self.entitlementIds = try container.decodeIfPresent([String].self, forKey: .entitlementIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalCount, forKey: .intervalCount)
        try container.encodeIfPresent(self.worth, forKey: .worth)
        try container.encodeIfPresent(self.entitlementIds, forKey: .entitlementIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case price
        case interval
        case intervalCount
        case worth
        case entitlementIds
    }
}