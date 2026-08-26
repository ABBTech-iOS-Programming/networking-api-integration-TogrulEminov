import SwiftUI

struct ProductDescriptionView: View {
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            Text("Description")
                .font(
                    .system(
                        size: 15,
                        weight: .semibold
                    )
                )
                .foregroundStyle(.charcoalBrown)

            Text(description)
                .font(
                    .system(
                        size: 12,
                        weight: .regular
                    )
                )
                .foregroundStyle(.warmGray)
                .lineSpacing(3)
        }
        .padding(.top, 10)
        .padding(.bottom, 30)
    }
}
