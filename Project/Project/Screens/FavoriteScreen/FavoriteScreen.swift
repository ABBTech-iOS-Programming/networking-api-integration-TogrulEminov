import SwiftUI

struct FavoriteScreen: View {

    @Environment(FavoriteViewModel.self)
    private var favoriteVM

    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
    ]

    var body: some View {
        ScrollView(
            .vertical,
            showsIndicators: false
        ) {
            if favoriteVM.favoriteProducts.isEmpty {

                ContentUnavailableView(
                    "No Favorites",
                    systemImage: "heart.slash",
                    description: Text(
                        "Products you add to favorites will appear here."
                    )
                )
                .frame(maxWidth: .infinity)
                .padding(.top, 100)

            } else {

                LazyVGrid(
                    columns: columns,
                    spacing: 10
                ) {
                    ForEach(
                        favoriteVM.favoriteProducts
                    ) { product in

                        ProductCard(
                            product: product
                        )
                    }
                }
                .padding()
            }
        }
        .background(.softIvory)
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.inline)
    }
}
