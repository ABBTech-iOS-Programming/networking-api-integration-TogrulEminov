import SwiftUI

struct ProductDetailsScreen: View {

    let product: Product

    @Environment(FavoriteViewModel.self)
    private var favoriteVM

    @State private var selectedIndex = 0
    @State private var quantityVM = QuontityViewModel()

    private var isFavorite: Bool {
        favoriteVM.isFavorite(product)
    }

    private var unitPrice: Double {
        product.price ?? 0
    }

    private var discountPercentage: Double {
        product.discountPercentage ?? 0
    }

    private var discountedUnitPrice: Double {
        unitPrice * (1 - discountPercentage / 100)
    }

    private var originalTotalPrice: Double {
        unitPrice * Double(quantityVM.count)
    }

    private var discountedTotalPrice: Double {
        discountedUnitPrice * Double(quantityVM.count)
    }

    private var productImages: [String] {
        product.images ?? []
    }

    private var productTitle: String {
        product.title ?? "Unknown Product"
    }

    private var productTags: [String] {
        product.tags ?? []
    }

    private var productRating: Double {
        product.rating ?? 0
    }

    private var reviewCount: Int {
        product.reviews?.count ?? 0
    }

    private var stockCount: Int {
        product.stock ?? 0
    }

    private var productDescription: String {
        product.description ?? ""
    }

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {

                ProductGalleryView(
                    images: productImages,
                    selectedIndex: $selectedIndex
                )

                VStack(alignment: .leading, spacing: 10) {

                    ProductInfoView(
                        title: productTitle,
                        categories: productTags
                    )

                    ProductRatingStockView(
                        rating: productRating,
                        reviewCount: reviewCount,
                        stockCount: stockCount
                    )

                    Divider()

                    ProductDescriptionView(
                        description: productDescription
                    )
                }
                .padding(.bottom, 10)

                QuontityStepper(
                    vm: quantityVM
                )
                ProductBottomBar(
                    originalPrice: originalTotalPrice,
                    discountedPrice: discountedTotalPrice,
                    discountPercentage: discountPercentage
                ) {
                    print("Add to cart")
                    print("Product:", productTitle)
                    print("Quantity:", quantityVM.count)
                    print("Unit price:", unitPrice)
                    print("Discount:", discountPercentage)
                    print("Original total:", originalTotalPrice)
                    print("Final total:", discountedTotalPrice)
                }
            }
            .padding(24)
            .padding(.bottom, 40)
        }
        .navigationTitle("Product Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {

                Button {
                    withAnimation(
                        .easeInOut(duration: 0.2)
                    ) {
                        favoriteVM.toggle(product)
                    }
                } label: {
                    Image(
                        systemName: isFavorite
                            ? "heart.fill"
                            : "heart"
                    )
                    .resizable()
                    .scaledToFit()
                    .frame(width: 26, height: 26)
                    .foregroundStyle(
                        isFavorite
                            ? .burntOrange
                            : .charcoalBrown
                    )
                }
            }
            .sharedBackgroundVisibility(.hidden)
        }
    }
}
