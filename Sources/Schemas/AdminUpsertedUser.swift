import Foundation

/// A user to identify inline. Created if not found, or updated with any fields provided.
public struct AdminUpsertedUser: Codable, Hashable, Sendable {
    /// The ID of the user in your database.
    public let id: String
    /// The user's email address. Required if subscribeToEmails is true.
    public let email: String?
    /// The name to refer to the user by in emails.
    public let name: String?
    /// The user's IANA timezone name.
    public let tz: String?
    /// The date the user signed up, as YYYY-MM-DD.
    public let signUpDate: String?
    /// Device tokens for push notifications.
    public let deviceTokens: [String]?
    /// Whether the user receives Trophy emails. If false, no email address is stored.
    public let subscribeToEmails: Bool?
    /// User attributes as key-value pairs.
    public let attributes: [String: String?]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        email: String? = nil,
        name: String? = nil,
        tz: String? = nil,
        signUpDate: String? = nil,
        deviceTokens: [String]? = nil,
        subscribeToEmails: Bool? = nil,
        attributes: [String: String?]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.email = email
        self.name = name
        self.tz = tz
        self.signUpDate = signUpDate
        self.deviceTokens = deviceTokens
        self.subscribeToEmails = subscribeToEmails
        self.attributes = attributes
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.tz = try container.decodeIfPresent(String.self, forKey: .tz)
        self.signUpDate = try container.decodeIfPresent(String.self, forKey: .signUpDate)
        self.deviceTokens = try container.decodeIfPresent([String].self, forKey: .deviceTokens)
        self.subscribeToEmails = try container.decodeIfPresent(Bool.self, forKey: .subscribeToEmails)
        self.attributes = try container.decodeIfPresent([String: String?].self, forKey: .attributes)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.tz, forKey: .tz)
        try container.encodeIfPresent(self.signUpDate, forKey: .signUpDate)
        try container.encodeIfPresent(self.deviceTokens, forKey: .deviceTokens)
        try container.encodeIfPresent(self.subscribeToEmails, forKey: .subscribeToEmails)
        try container.encodeIfPresent(self.attributes, forKey: .attributes)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case email
        case name
        case tz
        case signUpDate
        case deviceTokens
        case subscribeToEmails
        case attributes
    }
}