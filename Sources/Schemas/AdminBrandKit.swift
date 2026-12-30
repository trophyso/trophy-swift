import Foundation

/// The organization's brand kit.
public struct AdminBrandKit: Codable, Hashable, Sendable {
    /// The name of the app or platform.
    public let appName: String
    /// The URL of the app's website.
    public let websiteUrl: String
    /// The app's App Store URL, or `null` if not set.
    public let appStoreUrl: String?
    /// The app's Play Store URL, or `null` if not set.
    public let playStoreUrl: String?
    /// What the app is and who uses it, or `null` if not set.
    public let appDescription: String?
    /// Company logo used in emails, or `null` if none is set.
    public let logo: AdminBrandKitLogo?
    /// App icon used in push notification previews, or `null` if none is set.
    public let appIcon: AdminBrandKitAppIcon?
    /// Primary brand color as hex (`#RGB` or `#RRGGBB`), `rgb(r,g,b)`, or `rgba(r,g,b,a)`.
    public let brandColor: String
    public let font: AdminFontFamily
    /// Messages whose tone agents match.
    public let voiceExamples: [AdminVoiceExample]
    /// Whether agents can use emoji.
    public let emoji: Bool
    /// Limits on what agents can say, or `null` if not set.
    public let additionalGuardrails: String?
    /// The parts of the app people use.
    public let features: [AdminFeature]
    /// What user attributes mean, keyed by attribute key.
    public let userAttributes: [String: String]
    /// Pages agents can link to.
    public let destinations: [AdminDestination]
    /// Images agents can show in emails.
    public let assets: [AdminAsset]
    /// The URL where users manage their subscription, or `null` if not set.
    public let billingUrl: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        appName: String,
        websiteUrl: String,
        appStoreUrl: String? = nil,
        playStoreUrl: String? = nil,
        appDescription: String? = nil,
        logo: AdminBrandKitLogo? = nil,
        appIcon: AdminBrandKitAppIcon? = nil,
        brandColor: String,
        font: AdminFontFamily,
        voiceExamples: [AdminVoiceExample],
        emoji: Bool,
        additionalGuardrails: String? = nil,
        features: [AdminFeature],
        userAttributes: [String: String],
        destinations: [AdminDestination],
        assets: [AdminAsset],
        billingUrl: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.appName = appName
        self.websiteUrl = websiteUrl
        self.appStoreUrl = appStoreUrl
        self.playStoreUrl = playStoreUrl
        self.appDescription = appDescription
        self.logo = logo
        self.appIcon = appIcon
        self.brandColor = brandColor
        self.font = font
        self.voiceExamples = voiceExamples
        self.emoji = emoji
        self.additionalGuardrails = additionalGuardrails
        self.features = features
        self.userAttributes = userAttributes
        self.destinations = destinations
        self.assets = assets
        self.billingUrl = billingUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appName = try container.decode(String.self, forKey: .appName)
        self.websiteUrl = try container.decode(String.self, forKey: .websiteUrl)
        self.appStoreUrl = try container.decodeIfPresent(String.self, forKey: .appStoreUrl)
        self.playStoreUrl = try container.decodeIfPresent(String.self, forKey: .playStoreUrl)
        self.appDescription = try container.decodeIfPresent(String.self, forKey: .appDescription)
        self.logo = try container.decodeIfPresent(AdminBrandKitLogo.self, forKey: .logo)
        self.appIcon = try container.decodeIfPresent(AdminBrandKitAppIcon.self, forKey: .appIcon)
        self.brandColor = try container.decode(String.self, forKey: .brandColor)
        self.font = try container.decode(AdminFontFamily.self, forKey: .font)
        self.voiceExamples = try container.decode([AdminVoiceExample].self, forKey: .voiceExamples)
        self.emoji = try container.decode(Bool.self, forKey: .emoji)
        self.additionalGuardrails = try container.decodeIfPresent(String.self, forKey: .additionalGuardrails)
        self.features = try container.decode([AdminFeature].self, forKey: .features)
        self.userAttributes = try container.decode([String: String].self, forKey: .userAttributes)
        self.destinations = try container.decode([AdminDestination].self, forKey: .destinations)
        self.assets = try container.decode([AdminAsset].self, forKey: .assets)
        self.billingUrl = try container.decodeIfPresent(String.self, forKey: .billingUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.appName, forKey: .appName)
        try container.encode(self.websiteUrl, forKey: .websiteUrl)
        try container.encodeIfPresent(self.appStoreUrl, forKey: .appStoreUrl)
        try container.encodeIfPresent(self.playStoreUrl, forKey: .playStoreUrl)
        try container.encodeIfPresent(self.appDescription, forKey: .appDescription)
        try container.encodeIfPresent(self.logo, forKey: .logo)
        try container.encodeIfPresent(self.appIcon, forKey: .appIcon)
        try container.encode(self.brandColor, forKey: .brandColor)
        try container.encode(self.font, forKey: .font)
        try container.encode(self.voiceExamples, forKey: .voiceExamples)
        try container.encode(self.emoji, forKey: .emoji)
        try container.encodeIfPresent(self.additionalGuardrails, forKey: .additionalGuardrails)
        try container.encode(self.features, forKey: .features)
        try container.encode(self.userAttributes, forKey: .userAttributes)
        try container.encode(self.destinations, forKey: .destinations)
        try container.encode(self.assets, forKey: .assets)
        try container.encodeIfPresent(self.billingUrl, forKey: .billingUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case appName
        case websiteUrl
        case appStoreUrl
        case playStoreUrl
        case appDescription
        case logo
        case appIcon
        case brandColor
        case font
        case voiceExamples
        case emoji
        case additionalGuardrails
        case features
        case userAttributes
        case destinations
        case assets
        case billingUrl
    }
}