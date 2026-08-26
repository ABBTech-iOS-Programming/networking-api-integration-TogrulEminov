import SwiftUI

struct ProductInfoView: View {
    let title: String
    let categories: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            Text(title)
                .font(
                    .system(
                        size: 20,
                        weight: .bold
                    )
                )
                .foregroundStyle(.charcoalBrown)

            Text(
                categories.joined(separator: " · ")
            )
            .font(
                .system(
                    size: 12,
                    weight: .medium
                )
            )
            .foregroundStyle(.warmGray)
        }
    }
}
