import Foundation

/// A message that sounds like the app.
public struct AdminVoiceExample: Codable, Hashable, Sendable {
    /// The channel the message is for.
    public let channel: AdminVoiceExampleChannel
    /// The message.
    public let text: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        channel: AdminVoiceExampleChannel,
        text: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.channel = channel
        self.text = text
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.channel = try container.decode(AdminVoiceExampleChannel.self, forKey: .channel)
        self.text = try container.decode(String.self, forKey: .text)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.channel, forKey: .channel)
        try container.encode(self.text, forKey: .text)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case channel
        case text
    }
}