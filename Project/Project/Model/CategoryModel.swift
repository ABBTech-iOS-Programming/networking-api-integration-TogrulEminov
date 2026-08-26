import Foundation

typealias CategoriesResponse = [String]

struct ProductResults: Decodable {
    let products: [Product]
}
struct Product: Decodable, Identifiable, Hashable {
    let id: Int?
    let title: String?
    let description: String?
    let category: String?
    let price: Double?
    let discountPercentage: Double?
    let rating: Double?
    let stock: Int?
    let tags: CategoriesResponse?
    let brand: String?
    let sku: String?
    let weight: Int?
    let availabilityStatus: String?
    let reviews: [Review]?
    let images: [String]?
    let thumbnail: String?
}

struct Review: Decodable, Hashable {
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
    let reviewerEmail: String
}
