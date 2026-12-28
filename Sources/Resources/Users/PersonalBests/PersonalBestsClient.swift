import Foundation

public final class PersonalBestsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get a user's longest streak.
    ///
    /// ```swift
    /// import Foundation
    /// import Trophy
    ///
    /// private func main() async throws {
    ///     let client = TrophyApiClient(
    ///         apiKey: "<value>",
    ///         sdkVersion: "<X-SDK-VERSION>"
    ///     )
    ///
    ///     _ = try await client.users.personalBests.streak(id: "userId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: ID of the user.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func streak(id: String, requestOptions: RequestOptions? = nil) async throws -> PersonalBestStreakResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/users/\(id)/personal-bests/streak",
            requestOptions: requestOptions,
            responseType: PersonalBestStreakResponse.self
        )
    }
}