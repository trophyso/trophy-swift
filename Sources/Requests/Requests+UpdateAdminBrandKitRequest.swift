import Foundation

extension Requests {
    public struct UpdateAdminBrandKitRequest: Codable, Hashable, Sendable {
        /// The name of the app or platform. Send an empty string to clear it.
        public let appName: String?
        /// The URL of the app's website. Send an empty string to clear it.
        public let websiteUrl: String?
        /// The app's App Store URL, or `null` to clear it.
        public let appStoreUrl: String?
        /// The app's Play Store URL, or `null` to clear it.
        public let playStoreUrl: String?
        /// What the app is and who uses it, or `null` to clear it.
        public let appDescription: String?
        /// Company logo, or `null` to clear it.
        public let logo: UpdateAdminBrandKitRequestLogo?
        /// App icon, or `null` to clear it.
        public let appIcon: UpdateAdminBrandKitRequestAppIcon?
        /// Primary brand color as hex (`#RGB` or `#RRGGBB`), `rgb(r,g,b)`, or `rgba(r,g,b,a)`.
        public let brandColor: String?
        public let font: AdminFontFamily?
        /// Messages whose tone agents match, replacing the current ones.
        public let voiceExamples: [AdminVoiceExample]?
        /// Whether agents can use emoji.
        public let emoji: Bool?
        /// Limits on what agents can say, or `null` to clear them.
        public let additionalGuardrails: String?
        /// The parts of the app people use, replacing the current ones.
        public let features: [AdminFeature]?
        /// What user attributes mean, keyed by attribute key, replacing the current ones.
        public let userAttributes: [String: String]?
        /// Pages agents can link to, replacing the current ones.
        public let destinations: [AdminDestination]?
        /// Images agents can show in emails, replacing the current ones.
        public let assets: [AdminAsset]?
        /// The URL where users manage their subscription, or `null` to clear it.
        public let billingUrl: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            appName: String? = nil,
            websiteUrl: String? = nil,
            appStoreUrl: String? = nil,
            playStoreUrl: String? = nil,
            appDescription: String? = nil,
            logo: UpdateAdminBrandKitRequestLogo? = nil,
            appIcon: UpdateAdminBrandKitRequestAppIcon? = nil,
            brandColor: String? = nil,
            font: AdminFontFamily? = nil,
            voiceExamples: [AdminVoiceExample]? = nil,
            emoji: Bool? = nil,
            additionalGuardrails: String? = nil,
            features: [AdminFeature]? = nil,
            userAttributes: [String: String]? = nil,
            destinations: [AdminDestination]? = nil,
            assets: [AdminAsset]? = nil,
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
            self.appName = try container.decodeIfPresent(String.self, forKey: .appName)
            self.websiteUrl = try container.decodeIfPresent(String.self, forKey: .websiteUrl)
            self.appStoreUrl = try container.decodeIfPresent(String.self, forKey: .appStoreUrl)
            self.playStoreUrl = try container.decodeIfPresent(String.self, forKey: .playStoreUrl)
            self.appDescription = try container.decodeIfPresent(String.self, forKey: .appDescription)
            self.logo = try container.decodeIfPresent(UpdateAdminBrandKitRequestLogo.self, forKey: .logo)
            self.appIcon = try container.decodeIfPresent(UpdateAdminBrandKitRequestAppIcon.self, forKey: .appIcon)
            self.brandColor = try container.decodeIfPresent(String.self, forKey: .brandColor)
            self.font = try container.decodeIfPresent(AdminFontFamily.self, forKey: .font)
            self.voiceExamples = try container.decodeIfPresent([AdminVoiceExample].self, forKey: .voiceExamples)
            self.emoji = try container.decodeIfPresent(Bool.self, forKey: .emoji)
            self.additionalGuardrails = try container.decodeIfPresent(String.self, forKey: .additionalGuardrails)
            self.features = try container.decodeIfPresent([AdminFeature].self, forKey: .features)
            self.userAttributes = try container.decodeIfPresent([String: String].self, forKey: .userAttributes)
            self.destinations = try container.decodeIfPresent([AdminDestination].self, forKey: .destinations)
            self.assets = try container.decodeIfPresent([AdminAsset].self, forKey: .assets)
            self.billingUrl = try container.decodeIfPresent(String.self, forKey: .billingUrl)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.appName, forKey: .appName)
            try container.encodeIfPresent(self.websiteUrl, forKey: .websiteUrl)
            try container.encodeIfPresent(self.appStoreUrl, forKey: .appStoreUrl)
            try container.encodeIfPresent(self.playStoreUrl, forKey: .playStoreUrl)
            try container.encodeIfPresent(self.appDescription, forKey: .appDescription)
            try container.encodeIfPresent(self.logo, forKey: .logo)
            try container.encodeIfPresent(self.appIcon, forKey: .appIcon)
            try container.encodeIfPresent(self.brandColor, forKey: .brandColor)
            try container.encodeIfPresent(self.font, forKey: .font)
            try container.encodeIfPresent(self.voiceExamples, forKey: .voiceExamples)
            try container.encodeIfPresent(self.emoji, forKey: .emoji)
            try container.encodeIfPresent(self.additionalGuardrails, forKey: .additionalGuardrails)
            try container.encodeIfPresent(self.features, forKey: .features)
            try container.encodeIfPresent(self.userAttributes, forKey: .userAttributes)
            try container.encodeIfPresent(self.destinations, forKey: .destinations)
            try container.encodeIfPresent(self.assets, forKey: .assets)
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
}