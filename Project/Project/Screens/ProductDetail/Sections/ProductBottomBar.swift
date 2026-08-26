import SwiftUI

struct ProductBottomBar: View {

    let originalPrice: Double
    let discountedPrice: Double
    let discountPercentage: Double

    let onAddToCart: () -> Void

    var body: some View {
        HStack(spacing: 16) {

            ProductPriceView(
                originalPrice: originalPrice,
                discountedPrice: discountedPrice,
                discountPercentage: discountPercentage
            )

            Spacer()

            Button {
                onAddToCart()
            } label: {
                Text("Add to Cart")
                    .font(
                        .system(
                            size: 15,
                            weight: .semibold
                        )
                    )
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 19)
            }
            .frame(maxWidth: 210)
            .background(.burntOrange)
            .clipShape(
                RoundedRectangle(cornerRadius: 18)
            )
        }
    }
}
