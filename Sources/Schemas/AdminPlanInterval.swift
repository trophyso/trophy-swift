import Foundation

/// The unit of a plan's billing period.
public enum AdminPlanInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case day
    case week
    case month
    case year
}