import Foundation

/// Response containing the subscriptions written and any per-item issues.
public struct SetSubscriptionsResponse: Codable, Hashable, Sendable {
    /// Array of subscriptions created or replaced, in the request's order.
    public let subscriptions: [AdminSubscription]
    /// Array of issues for subscriptions that couldn't be saved, by index.
    public let issues: [AdminIssue]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        subscriptions: [AdminSubscription],
        issues: [AdminIssue],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.subscriptions = subscriptions
        self.issues = issues
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subscriptions = try container.decode([AdminSubscription].self, forKey: .subscriptions)
        self.issues = try container.decode([AdminIssue].self, forKey: .issues)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.subscriptions, forKey: .subscriptions)
        try container.encode(self.issues, forKey: .issues)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case subscriptions
        case issues
    }
}