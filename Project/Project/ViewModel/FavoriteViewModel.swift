import Foundation
import Observation

@Observable
final class FavoriteViewModel {

    private(set) var favoriteProducts: [Product] = []

    func isFavorite(_ product: Product) -> Bool {
        favoriteProducts.contains {
            $0.id == product.id
        }
    }

    func toggle(_ product: Product) {
        if isFavorite(product) {
            remove(product)
        } else {
            add(product)
        }
    }

    private func add(_ product: Product) {
        guard !isFavorite(product) else {
            return
        }

        favoriteProducts.append(product)
    }

    private func remove(_ product: Product) {
        favoriteProducts.removeAll {
            $0.id == product.id
        }
    }
}
