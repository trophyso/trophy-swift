import Foundation

/// A user's subscription to one of your plans.
public struct AdminSubscription: Codable, Hashable, Sendable {
    /// The subscription's ID.
    public let id: String
    /// The user's ID in your database.
    public let userId: String
    /// The subscription's key, unique per user and source. A Stripe subscription's is its ID, and a Stripe one-time purchase's is its Checkout Session ID. A RevenueCat subscription's or one-time purchase's is its ID.
    public let key: String
    /// Where the subscription comes from. Only `api` subscriptions can be written and deleted through the Admin API; those from Stripe or RevenueCat are read-only.
    public let source: AdminSubscriptionSource
    /// The plan's key, or `null` if the plan was deleted, or the subscription's product grants no plan.
    public let plan: String?
    /// The product ID, usually from your billing provider.
    public let product: String?
    public let status: AdminSubscriptionStatus
    /// Whether the subscription will renew at the end of the billing period.
    public let willRenew: Bool
    /// How often the subscription renews; `null` for lifetime.
    public let interval: AdminPlanInterval?
    /// How many intervals make one billing period; `null` for lifetime.
    public let intervalCount: Int?
    /// The price per billing period, in `currency`.
    public let price: Double?
    /// The currency of `price`, as an ISO 4217 code.
    public let currency: String?
    /// When the subscription started.
    public let startedAt: Date
    /// When the trial ends.
    public let trialEndsAt: Date?
    /// When the current billing period ends.
    public let periodEndsAt: Date?
    /// When the subscription ended. Only set for expired subscriptions.
    public let endedAt: Date?
    /// When the subscription was created.
    public let created: Date
    /// When the subscription was last changed.
    public let updated: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        userId: String,
        key: String,
        source: AdminSubscriptionSource,
        plan: String? = nil,
        product: String? = nil,
        status: AdminSubscriptionStatus,
        willRenew: Bool,
        interval: AdminPlanInterval? = nil,
        intervalCount: Int? = nil,
        price: Double? = nil,
        currency: String? = nil,
        startedAt: Date,
        trialEndsAt: Date? = nil,
        periodEndsAt: Date? = nil,
        endedAt: Date? = nil,
        created: Date,
        updated: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.userId = userId
        self.key = key
        self.source = source
        self.plan = plan
        self.product = product
        self.status = status
        self.willRenew = willRenew
        self.interval = interval
        self.intervalCount = intervalCount
        self.price = price
        self.currency = currency
        self.startedAt = startedAt
        self.trialEndsAt = trialEndsAt
        self.periodEndsAt = periodEndsAt
        self.endedAt = endedAt
        self.created = created
        self.updated = updated
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.key = try container.decode(String.self, forKey: .key)
        self.source = try container.decode(AdminSubscriptionSource.self, forKey: .source)
        self.plan = try container.decodeIfPresent(String.self, forKey: .plan)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.status = try container.decode(AdminSubscriptionStatus.self, forKey: .status)
        self.willRenew = try container.decode(Bool.self, forKey: .willRenew)
        self.interval = try container.decodeIfPresent(AdminPlanInterval.self, forKey: .interval)
        self.intervalCount = try container.decodeIfPresent(Int.self, forKey: .intervalCount)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.currency = try container.decodeIfPresent(String.self, forKey: .currency)
        self.startedAt = try container.decode(Date.self, forKey: .startedAt)
        self.trialEndsAt = try container.decodeIfPresent(Date.self, forKey: .trialEndsAt)
        self.periodEndsAt = try container.decodeIfPresent(Date.self, forKey: .periodEndsAt)
        self.endedAt = try container.decodeIfPresent(Date.self, forKey: .endedAt)
        self.created = try container.decode(Date.self, forKey: .created)
        self.updated = try container.decode(Date.self, forKey: .updated)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.userId, forKey: .userId)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.source, forKey: .source)
        try container.encodeIfPresent(self.plan, forKey: .plan)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.willRenew, forKey: .willRenew)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalCount, forKey: .intervalCount)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encode(self.startedAt, forKey: .startedAt)
        try container.encodeIfPresent(self.trialEndsAt, forKey: .trialEndsAt)
        try container.encodeIfPresent(self.periodEndsAt, forKey: .periodEndsAt)
        try container.encodeIfPresent(self.endedAt, forKey: .endedAt)
        try container.encode(self.created, forKey: .created)
        try container.encode(self.updated, forKey: .updated)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case userId
        case key
        case source
        case plan
        case product
        case status
        case willRenew
        case interval
        case intervalCount
        case price
        case currency
        case startedAt
        case trialEndsAt
        case periodEndsAt
        case endedAt
        case created
        case updated
    }
}