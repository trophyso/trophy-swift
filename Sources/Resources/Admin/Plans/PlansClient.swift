import Foundation

public final class PlansClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// List plans.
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
    ///     _ = try await client.admin.plans.list(
    ///         limit: 1,
    ///         skip: 1
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter limit: Number of records to return.
    /// - Parameter skip: Number of records to skip from the start of the list.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(limit: Int? = nil, skip: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> ListPlansResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/plans",
            queryParams: [
                "limit": limit.map { .int($0) }, 
                "skip": skip.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListPlansResponse.self
        )
    }

    /// Create plans.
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
    ///     _ = try await client.admin.plans.create(request: [
    ///         CreatePlanRequestItem(
    ///             key: "pro",
    ///             name: "Pro",
    ///             price: 10,
    ///             interval: .month,
    ///             worth: 120,
    ///             entitlementIds: [
    ///                 "660e8400-e29b-41d4-a716-446655440000"
    ///             ]
    ///         ),
    ///         CreatePlanRequestItem(
    ///             key: "quarterly",
    ///             name: "Quarterly",
    ///             price: 25,
    ///             interval: .month,
    ///             intervalCount: 3,
    ///             worth: 120
    ///         )
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: CreatePlansRequest, requestOptions: RequestOptions? = nil) async throws -> CreatePlansResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/plans",
            body: request,
            requestOptions: requestOptions,
            responseType: CreatePlansResponse.self
        )
    }

    /// Delete plans by ID. Subscriptions to a deleted plan stay, with `plan` set to `null`.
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
    ///     _ = try await client.admin.plans.delete(ids: [
    ///         "550e8400-e29b-41d4-a716-446655440000",
    ///         "550e8400-e29b-41d4-a716-446655440001"
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter ids: Plan IDs to delete. Repeat the query param or provide a comma-separated list.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(ids: [String]? = nil, requestOptions: RequestOptions? = nil) async throws -> DeletePlansResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/plans",
            queryParams: [
                "ids": ids.map { .stringArray($0) }
            ],
            requestOptions: requestOptions,
            responseType: DeletePlansResponse.self
        )
    }

    /// Update plans by ID. Fields you leave out don't change.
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
    ///     _ = try await client.admin.plans.update(request: [
    ///         UpdatePlanRequestItem(
    ///             id: "550e8400-e29b-41d4-a716-446655440000",
    ///             name: "Pro (annual)",
    ///             price: 100,
    ///             interval: .year
    ///         ),
    ///         UpdatePlanRequestItem(
    ///             id: "550e8400-e29b-41d4-a716-446655440001",
    ///             worth: 150
    ///         )
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(request: UpdatePlansRequest, requestOptions: RequestOptions? = nil) async throws -> UpdatePlansResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/plans",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdatePlansResponse.self
        )
    }

    /// Get a plan by ID.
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
    ///     _ = try await client.admin.plans.get(id: "550e8400-e29b-41d4-a716-446655440000")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The UUID of the plan to retrieve.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(id: String, requestOptions: RequestOptions? = nil) async throws -> AdminPlan {
        return try await httpClient.performRequest(
            method: .get,
            path: "/plans/\(id)",
            requestOptions: requestOptions,
            responseType: AdminPlan.self
        )
    }
}