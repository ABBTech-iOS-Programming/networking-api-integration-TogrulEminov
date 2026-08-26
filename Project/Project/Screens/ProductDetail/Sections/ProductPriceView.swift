import SwiftUI

struct ProductPriceView: View {

    let originalPrice: Double
    let discountedPrice: Double
    let discountPercentage: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {

            Text("Price")
                .font(.system(size: 11, weight: .regular))
                .foregroundStyle(.warmGray)

            Text(
                discountedPrice,
                format: .currency(code: "USD")
            )
            .font(.system(size: 24, weight: .bold))
            .foregroundStyle(.burntOrange)

            if discountPercentage > 0 {
                HStack(spacing: 6) {

                    Text(
                        originalPrice,
                        format: .currency(code: "USD")
                    )
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.warmGray)
                    .strikethrough()

                    Text(
                        "\(discountPercentage, specifier: "%.2f")% OFF"
                    )
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.forestGreen)
                }
            }
        }
    }
}
