import Foundation

/// Where the subscription comes from. Only `api` subscriptions can be written and deleted through the Admin API; those from Stripe or RevenueCat are read-only.
public enum AdminSubscriptionSource: String, Codable, Hashable, CaseIterable, Sendable {
    case api
    case stripe
    case revenuecat
}