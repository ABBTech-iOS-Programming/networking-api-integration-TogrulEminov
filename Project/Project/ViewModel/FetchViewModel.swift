import Foundation
import Observation

@MainActor
@Observable
final class FetchViewModel {

    private(set) var products: [Product] = []
    private(set) var categories: CategoriesResponse = []

    private(set) var productState: NetworkProductState = .idle
    private(set) var categoryState: NetworkCategoryState = .idle

    var selectedCategory: String?
    var searchText = ""

    private let baseURL = "https://dummyjson.com/products"

    var filteredProducts: [Product] {
        let query =
            searchText
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !query.isEmpty else {
            return products
        }

        return products.filter {
            ($0.title ?? "")
                .localizedCaseInsensitiveContains(query)
        }
    }

    func loadInitialData() async {
        async let products: Void = loadProducts()
        async let categories: Void = loadCategories()

        _ = await (products, categories)
    }

    func selectCategory(_ category: String?) async {
        selectedCategory = category
        await loadProducts()
    }

    func loadProducts() async {
        productState = .loading

        do {
            let data = try await fetchProducts(
                category: selectedCategory
            )

            products = data
            productState = data.isEmpty ? .empty : .loaded

        } catch {
            handleProductError(error)
        }
    }

    func loadCategories() async {
        categoryState = .loading

        do {
            let data = try await fetchCategories()

            categories = data
            categoryState = data.isEmpty ? .empty : .loaded

        } catch {
            handleCategoryError(error)
        }
    }

    private func fetchProducts(
        category: String?
    ) async throws -> [Product] {

        let urlString: String

        if let category, !category.isEmpty {
            urlString =
                "\(baseURL)/category/\(category)?limit=20"
        } else {
            urlString =
                "\(baseURL)?limit=0"
        }

        let data = try await request(urlString)

        return try JSONDecoder().decode(
            ProductResults.self,
            from: data
        ).products
    }

    private func fetchCategories() async throws -> CategoriesResponse {
        let data = try await request(
            "\(baseURL)/category-list"
        )

        return try JSONDecoder().decode(
            CategoriesResponse.self,
            from: data
        )
    }

    private func request(
        _ urlString: String
    ) async throws -> Data {

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard
            let httpResponse = response as? HTTPURLResponse,
            (200...299).contains(httpResponse.statusCode)
        else {
            throw URLError(.badServerResponse)
        }

        return data
    }

    private func handleProductError(_ error: Error) {
        if isCancellation(error) {
            productState =
                products.isEmpty
                ? .idle
                : .loaded

            return
        }

        productState = .error(
            error.localizedDescription
        )
    }

    private func handleCategoryError(_ error: Error) {
        if isCancellation(error) {
            categoryState =
                categories.isEmpty
                ? .idle
                : .loaded

            return
        }

        categoryState = .error(
            error.localizedDescription
        )
    }

    private func isCancellation(_ error: Error) -> Bool {
        if error is CancellationError {
            return true
        }

        if let urlError = error as? URLError {
            return urlError.code == .cancelled
        }

        return false
    }
}
