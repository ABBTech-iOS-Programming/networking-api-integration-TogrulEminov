import SwiftUI

struct CardsContainer: View {

    @Environment(FetchViewModel.self) private var vm

    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
    ]

    var body: some View {
        content
    }

    @ViewBuilder
    private var content: some View {
        switch vm.productState {

        case .idle:
            EmptyView()

        case .loading:
            ProgressView()
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)

        case .loaded:
            if vm.filteredProducts.isEmpty {
                ContentUnavailableView(
                    "No Products",
                    systemImage: "magnifyingglass",
                    description: Text(
                        "No products match your search."
                    )
                )
            } else {
                LazyVGrid(
                    columns: columns,
                    spacing: 10
                ) {
                    ForEach(vm.filteredProducts) { product in
                        NavigationLink(
                            value: Route.productDetail(
                                product: product
                            )
                        ) {
                            ProductCard(
                                product: product
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

        case .empty:
            ContentUnavailableView(
                "No Products",
                systemImage: "shippingbox",
                description: Text(
                    "There are no products to display."
                )
            )
        case .error(let message):
            ContentUnavailableView {
                Label(
                    "Something went wrong",
                    systemImage: "exclamationmark.triangle"
                )
            } description: {
                Text(message)
            } actions: {
                Button("Retry") {
                    Task {
                        await vm.loadProducts()
                    }
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
}
