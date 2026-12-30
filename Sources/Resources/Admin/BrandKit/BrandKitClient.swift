import Foundation

public final class BrandKitClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get the brand kit.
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
    ///     _ = try await client.admin.brandKit.get()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(requestOptions: RequestOptions? = nil) async throws -> AdminBrandKit {
        return try await httpClient.performRequest(
            method: .get,
            path: "/brand-kit",
            requestOptions: requestOptions,
            responseType: AdminBrandKit.self
        )
    }

    /// Update the brand kit.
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
    ///     _ = try await client.admin.brandKit.update(request: .init(
    ///         appDescription: "A language learning app for adults.",
    ///         additionalGuardrails: "Never compare us to other language apps.",
    ///         destinations: [
    ///             AdminDestination(
    ///                 url: "https://app.example.com/lessons",
    ///                 description: "Every lesson, for messages about learning."
    ///             )
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(request: Requests.UpdateAdminBrandKitRequest, requestOptions: RequestOptions? = nil) async throws -> AdminBrandKit {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/brand-kit",
            body: request,
            requestOptions: requestOptions,
            responseType: AdminBrandKit.self
        )
    }
}