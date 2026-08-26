import Observation
import SwiftUI

enum Route: Hashable {
    case productDetail(product: Product)
}

@Observable
final class NavigationModel {

    var path = NavigationPath()

    func navigate(to route: Route) {
        path.append(route)
    }

    func back() {
        guard !path.isEmpty else {
            return
        }

        path.removeLast()
    }

    func popToRoot() {
        path = NavigationPath()
    }

    @ViewBuilder
    func destination(with route: Route) -> some View {
        switch route {
        case .productDetail(let product):
            ProductDetailsScreen(
                product: product

            )
        }
    }
}
