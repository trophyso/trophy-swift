import Foundation

public final class SubscriptionsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// List a user's subscriptions.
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
    ///     _ = try await client.admin.subscriptions.list(
    ///         userId: "user-123",
    ///         limit: 1,
    ///         skip: 1
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter userId: The user's ID in your database.
    /// - Parameter limit: Number of records to return.
    /// - Parameter skip: Number of records to skip from the start of the list.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(userId: String, limit: Int? = nil, skip: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> ListSubscriptionsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/subscriptions",
            queryParams: [
                "userId": .string(userId), 
                "limit": limit.map { .int($0) }, 
                "skip": skip.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListSubscriptionsResponse.self
        )
    }

    /// Create or replace subscriptions, each matched by `userId` and `key`. Send the whole subscription each time: fields you leave out reset to their defaults.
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
    ///     _ = try await client.admin.subscriptions.set(request: [
    ///         SetSubscriptionRequestItem(
    ///             userId: "user-123",
    ///             key: "sub_1QxYz",
    ///             plan: "pro",
    ///             status: .trialing,
    ///             product: "pro_monthly",
    ///             startedAt: "2026-09-10T09:00:00Z",
    ///             trialEndsAt: "2026-09-17T09:00:00Z",
    ///             periodEndsAt: "2026-09-17T09:00:00Z"
    ///         )
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func set(request: SetSubscriptionsRequest, requestOptions: RequestOptions? = nil) async throws -> SetSubscriptionsResponse {
        return try await httpClient.performRequest(
            method: .put,
            path: "/subscriptions",
            body: request,
            requestOptions: requestOptions,
            responseType: SetSubscriptionsResponse.self
        )
    }

    /// Delete subscriptions by ID. Subscriptions from Stripe or RevenueCat are read-only, so each of their IDs is returned as an issue.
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
    ///     _ = try await client.admin.subscriptions.delete(ids: [
    ///         "3c2b1a0f-9e8d-4c7b-a6f5-e4d3c2b1a0f9",
    ///         "550e8400-e29b-41d4-a716-446655440001"
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter ids: Subscription IDs to delete. Repeat the query param or provide a comma-separated list.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(ids: [String]? = nil, requestOptions: RequestOptions? = nil) async throws -> DeleteSubscriptionsResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/subscriptions",
            queryParams: [
                "ids": ids.map { .stringArray($0) }
            ],
            requestOptions: requestOptions,
            responseType: DeleteSubscriptionsResponse.self
        )
    }
}