import Foundation

public final class EntitlementsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// List entitlements.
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
    ///     _ = try await client.admin.entitlements.list(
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
    public func list(limit: Int? = nil, skip: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> ListEntitlementsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/entitlements",
            queryParams: [
                "limit": limit.map { .int($0) }, 
                "skip": skip.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListEntitlementsResponse.self
        )
    }

    /// Create entitlements.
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
    ///     _ = try await client.admin.entitlements.create(request: [
    ///         CreateEntitlementRequestItem(
    ///             key: "unlimited-exports",
    ///             name: "Unlimited exports",
    ///             description: "Export reports to CSV and PDF without monthly limits."
    ///         ),
    ///         CreateEntitlementRequestItem(
    ///             key: "priority-support",
    ///             name: "Priority support"
    ///         )
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: CreateEntitlementsRequest, requestOptions: RequestOptions? = nil) async throws -> CreateEntitlementsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/entitlements",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateEntitlementsResponse.self
        )
    }

    /// Delete entitlements by ID. Deleted entitlements are removed from any plans they were attached to.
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
    ///     _ = try await client.admin.entitlements.delete(ids: [
    ///         "660e8400-e29b-41d4-a716-446655440000",
    ///         "660e8400-e29b-41d4-a716-446655440001"
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter ids: Entitlement IDs to delete. Repeat the query param or provide a comma-separated list.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(ids: [String]? = nil, requestOptions: RequestOptions? = nil) async throws -> DeleteEntitlementsResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/entitlements",
            queryParams: [
                "ids": ids.map { .stringArray($0) }
            ],
            requestOptions: requestOptions,
            responseType: DeleteEntitlementsResponse.self
        )
    }

    /// Update entitlements by ID. Fields you leave out don't change.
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
    ///     _ = try await client.admin.entitlements.update(request: [
    ///         UpdateEntitlementRequestItem(
    ///             id: "660e8400-e29b-41d4-a716-446655440000",
    ///             name: "Unlimited data exports",
    ///             description: "Export CSV, PDF, and JSON reports."
    ///         ),
    ///         UpdateEntitlementRequestItem(
    ///             id: "660e8400-e29b-41d4-a716-446655440001"
    ///         )
    ///     ])
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(request: UpdateEntitlementsRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateEntitlementsResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/entitlements",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateEntitlementsResponse.self
        )
    }

    /// Get an entitlement by ID.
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
    ///     _ = try await client.admin.entitlements.get(id: "660e8400-e29b-41d4-a716-446655440000")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The UUID of the entitlement to retrieve.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(id: String, requestOptions: RequestOptions? = nil) async throws -> AdminEntitlement {
        return try await httpClient.performRequest(
            method: .get,
            path: "/entitlements/\(id)",
            requestOptions: requestOptions,
            responseType: AdminEntitlement.self
        )
    }
}