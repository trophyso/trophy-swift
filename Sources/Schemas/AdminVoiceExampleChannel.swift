import Foundation

/// The channel the message is for.
public enum AdminVoiceExampleChannel: String, Codable, Hashable, CaseIterable, Sendable {
    case email
    case push
}