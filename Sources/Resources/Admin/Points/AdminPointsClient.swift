import Foundation

public final class AdminPointsClient: Sendable {
    public let systems: SystemsClient
    public let boosts: BoostsClient
    public let levels: LevelsClient
    public let triggers: TriggersClient
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.systems = SystemsClient(config: config)
        self.boosts = BoostsClient(config: config)
        self.levels = LevelsClient(config: config)
        self.triggers = TriggersClient(config: config)
        self.httpClient = HTTPClient(config: config)
    }

    /// Set users' totals in points systems.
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
    ///     _ = try await client.admin.points.setTotals(request: .init(totals: [
    ///         SetPointsTotalsRequestTotalsItem(
    ///             user: AdminUpsertedUser(
    ///                 id: "user-123",
    ///                 email: "user@example.com",
    ///                 tz: "Europe/London"
    ///             ),
    ///             systemId: "0040fe51-6bce-4b44-b0ad-bddc4e123534",
    ///             total: 1200
    ///         ),
    ///         SetPointsTotalsRequestTotalsItem(
    ///             user: AdminUpsertedUser(
    ///                 id: "user-456"
    ///             ),
    ///             systemId: "0040fe51-6bce-4b44-b0ad-bddc4e123534",
    ///             total: 300
    ///         )
    ///     ]))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func setTotals(request: Requests.SetPointsTotalsRequest, requestOptions: RequestOptions? = nil) async throws -> SetPointsTotalsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/points/totals",
            body: request,
            requestOptions: requestOptions,
            responseType: SetPointsTotalsResponse.self
        )
    }
}