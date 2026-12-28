import Foundation

/// The user's longest streak.
public struct PersonalBestStreakResponse: Codable, Hashable, Sendable {
    /// The length of the streak. 0 if the user has never had one.
    public let length: Int
    /// The frequency of the streak.
    public let frequency: StreakFrequency
    /// The start date of the first period of the streak.
    public let started: String?
    /// The start date of the period the streak reached its length in.
    public let periodStart: String?
    /// The end date of the period the streak reached its length in.
    public let periodEnd: String?
    /// The timestamp the streak reached its length. Null for periods before 2025-11-25.
    public let extended: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        length: Int,
        frequency: StreakFrequency,
        started: String? = nil,
        periodStart: String? = nil,
        periodEnd: String? = nil,
        extended: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.length = length
        self.frequency = frequency
        self.started = started
        self.periodStart = periodStart
        self.periodEnd = periodEnd
        self.extended = extended
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.length = try container.decode(Int.self, forKey: .length)
        self.frequency = try container.decode(StreakFrequency.self, forKey: .frequency)
        self.started = try container.decodeIfPresent(String.self, forKey: .started)
        self.periodStart = try container.decodeIfPresent(String.self, forKey: .periodStart)
        self.periodEnd = try container.decodeIfPresent(String.self, forKey: .periodEnd)
        self.extended = try container.decodeIfPresent(Date.self, forKey: .extended)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.length, forKey: .length)
        try container.encode(self.frequency, forKey: .frequency)
        try container.encodeIfPresent(self.started, forKey: .started)
        try container.encodeIfPresent(self.periodStart, forKey: .periodStart)
        try container.encodeIfPresent(self.periodEnd, forKey: .periodEnd)
        try container.encodeIfPresent(self.extended, forKey: .extended)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case length
        case frequency
        case started
        case periodStart
        case periodEnd
        case extended
    }
}