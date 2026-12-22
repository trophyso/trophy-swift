import Foundation

/// A plan to create. Amounts are in your settings' `currency`.
public struct CreatePlanRequestItem: Codable, Hashable, Sendable {
    /// A unique key for the plan, used when setting subscriptions. 1–100 letters, numbers, hyphens or underscores, except `plural` and `singular`. Can't be changed.
    public let key: String
    /// The plan name.
    public let name: String
    /// The plan's usual price per billing period, or its one-time price when it has no interval.
    public let price: Double?
    /// How often the usual price renews. Leave out, or set to `null`, when it's one-time.
    public let interval: AdminPlanInterval?
    /// How many intervals make the usual price's billing period, like 3 with `interval: month` for a quarterly price. Defaults to 1. Needs an `interval`.
    public let intervalCount: Int?
    /// What a subscriber to the plan is worth to you, like their lifetime value (LTV).
    public let worth: Double
    /// Optional list of entitlement IDs to attach to this plan.
    public let entitlementIds: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        key: String,
        name: String,
        price: Double? = nil,
        interval: AdminPlanInterval? = nil,
        intervalCount: Int? = nil,
        worth: Double,
        entitlementIds: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.key = key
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
        self.key = try container.decode(String.self, forKey: .key)
        self.name = try container.decode(String.self, forKey: .name)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.interval = try container.decodeIfPresent(AdminPlanInterval.self, forKey: .interval)
        self.intervalCount = try container.decodeIfPresent(Int.self, forKey: .intervalCount)
        self.worth = try container.decode(Double.self, forKey: .worth)
        self.entitlementIds = try container.decodeIfPresent([String].self, forKey: .entitlementIds)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalCount, forKey: .intervalCount)
        try container.encode(self.worth, forKey: .worth)
        try container.encodeIfPresent(self.entitlementIds, forKey: .entitlementIds)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case key
        case name
        case price
        case interval
        case intervalCount
        case worth
        case entitlementIds
    }
}