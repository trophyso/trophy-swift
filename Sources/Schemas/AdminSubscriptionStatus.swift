import Foundation

public enum AdminSubscriptionStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case trialing
    case active
    case pastDue = "past_due"
    case paused
    case expired
}