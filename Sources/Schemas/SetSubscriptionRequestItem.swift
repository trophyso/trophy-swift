import Foundation

/// The subscription's current state. Fields you leave out reset to their defaults. Times are ISO 8601; without an offset, they're in the user's timezone.
public struct SetSubscriptionRequestItem: Codable, Hashable, Sendable {
    /// The user's ID in your database.
    public let userId: String
    /// The subscription's key, unique per user, like your payment provider's subscription ID. 1–100 letters, numbers, hyphens or underscores.
    public let key: String
    /// The plan's key.
    public let plan: String
    public let status: AdminSubscriptionStatus
    /// The product ID, usually from your billing provider.
    public let product: String?
    /// Whether the subscription will renew at the end of the billing period.
    public let willRenew: Bool?
    /// How often the subscription renews. Defaults to the plan's. `null` makes the subscription lifetime, which can't have a `periodEndsAt`, be `trialing` or renew.
    public let interval: AdminPlanInterval?
    /// How many intervals make one billing period. Needs an `interval`; defaults to 1.
    public let intervalCount: Int?
    /// The price per billing period, with a `currency`. Defaults to the plan's price in your settings' currency, so send a `price` with any other currency.
    public let price: Double?
    /// The currency of `price` and `amount`, as an ISO 4217 code.
    public let currency: AdminCurrency?
    /// When the subscription started. Defaults to when the subscription was first set.
    public let startedAt: String?
    /// When the trial ends. Can't be before `startedAt`.
    public let trialEndsAt: String?
    /// When the current billing period ends. Can't be before `startedAt`.
    public let periodEndsAt: String?
    /// When the subscription ended. Only for expired subscriptions. Defaults to when the subscription became expired.
    public let endedAt: String?
    /// A payment to record with this change, like a renewal, in `currency`.
    public let amount: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        userId: String,
        key: String,
        plan: String,
        status: AdminSubscriptionStatus,
        product: String? = nil,
        willRenew: Bool? = nil,
        interval: AdminPlanInterval? = nil,
        intervalCount: Int? = nil,
        price: Double? = nil,
        currency: AdminCurrency? = nil,
        startedAt: String? = nil,
        trialEndsAt: String? = nil,
        periodEndsAt: String? = nil,
        endedAt: String? = nil,
        amount: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.userId = userId
        self.key = key
        self.plan = plan
        self.status = status
        self.product = product
        self.willRenew = willRenew
        self.interval = interval
        self.intervalCount = intervalCount
        self.price = price
        self.currency = currency
        self.startedAt = startedAt
        self.trialEndsAt = trialEndsAt
        self.periodEndsAt = periodEndsAt
        self.endedAt = endedAt
        self.amount = amount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.key = try container.decode(String.self, forKey: .key)
        self.plan = try container.decode(String.self, forKey: .plan)
        self.status = try container.decode(AdminSubscriptionStatus.self, forKey: .status)
        self.product = try container.decodeIfPresent(String.self, forKey: .product)
        self.willRenew = try container.decodeIfPresent(Bool.self, forKey: .willRenew)
        self.interval = try container.decodeIfPresent(AdminPlanInterval.self, forKey: .interval)
        self.intervalCount = try container.decodeIfPresent(Int.self, forKey: .intervalCount)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.currency = try container.decodeIfPresent(AdminCurrency.self, forKey: .currency)
        self.startedAt = try container.decodeIfPresent(String.self, forKey: .startedAt)
        self.trialEndsAt = try container.decodeIfPresent(String.self, forKey: .trialEndsAt)
        self.periodEndsAt = try container.decodeIfPresent(String.self, forKey: .periodEndsAt)
        self.endedAt = try container.decodeIfPresent(String.self, forKey: .endedAt)
        self.amount = try container.decodeIfPresent(Double.self, forKey: .amount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.userId, forKey: .userId)
        try container.encode(self.key, forKey: .key)
        try container.encode(self.plan, forKey: .plan)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.product, forKey: .product)
        try container.encodeIfPresent(self.willRenew, forKey: .willRenew)
        try container.encodeIfPresent(self.interval, forKey: .interval)
        try container.encodeIfPresent(self.intervalCount, forKey: .intervalCount)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.currency, forKey: .currency)
        try container.encodeIfPresent(self.startedAt, forKey: .startedAt)
        try container.encodeIfPresent(self.trialEndsAt, forKey: .trialEndsAt)
        try container.encodeIfPresent(self.periodEndsAt, forKey: .periodEndsAt)
        try container.encodeIfPresent(self.endedAt, forKey: .endedAt)
        try container.encodeIfPresent(self.amount, forKey: .amount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case userId
        case key
        case plan
        case status
        case product
        case willRenew
        case interval
        case intervalCount
        case price
        case currency
        case startedAt
        case trialEndsAt
        case periodEndsAt
        case endedAt
        case amount
    }
}