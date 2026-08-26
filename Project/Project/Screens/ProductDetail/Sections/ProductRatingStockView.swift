import SwiftUI

struct ProductRatingStockView: View {
    let rating: Double
    let reviewCount: Int
    let stockCount: Int

    var body: some View {
        HStack {
            ratingView

            Spacer()

            stockView
        }
    }

    private var ratingView: some View {
        HStack(spacing: 6) {
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(.amber)

                Text(
                    rating.formatted(
                        .number.precision(
                            .fractionLength(1)
                        )
                    )
                )
                .font(
                    .system(
                        size: 14,
                        weight: .regular
                    )
                )
                .foregroundStyle(.amber)
            }

            Text("(\(reviewCount) reviews)")
                .font(
                    .system(
                        size: 11,
                        weight: .regular
                    )
                )
                .foregroundStyle(.warmGray)
        }
    }

    private var stockView: some View {
        Text("In Stock: \(stockCount)")
            .font(
                .system(
                    size: 12,
                    weight: .medium
                )
            )
            .padding(.vertical, 7)
            .padding(.horizontal, 16)
            .background(.mintGreen)
            .foregroundStyle(.forestGreen)
            .clipShape(
                RoundedRectangle(cornerRadius: 14)
            )
    }
}
