import SDWebImageSwiftUI
import SwiftUI

struct ProductCard: View {

    let product: Product

    @Environment(FavoriteViewModel.self) private var favoriteVM

    @Environment(NavigationModel.self) private var navigation

    private var isFavorite: Bool {
        favoriteVM.isFavorite(product)
    }

    private var imageArea: some View {
        ZStack(alignment: .topLeading) {
            WebImage(
                url: URL(
                    string: product.thumbnail ?? ""
                )
            ) { image in
                image
                    .resizable()
                    .padding(10)
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 108)
                    .background(.warmIvory)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 14)
                    )
            } placeholder: {
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .frame(height: 108)
            }

            HStack(spacing: 2) {
                Image(systemName: "star.fill")
                    .resizable()
                    .frame(width: 12, height: 12)
                    .foregroundStyle(.amber)

                Text(
                    String(
                        format: "%.1f",
                        product.rating ?? 0
                    )
                )
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(.amber)
            }
            .padding(.leading, 12)
            .padding(.top, 12)
        }
    }

    private var textArea: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(product.title ?? "Unknown Product")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(.charcoalBrown)
                .multilineTextAlignment(.leading)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )

            Text(product.category ?? "Unknown Category")
                .font(.system(size: 10, weight: .regular))
                .foregroundStyle(.warmGray)
                .textCase(.uppercase)
        }
    }

    private var bottomArea: some View {
        HStack {
            Text(
                String(
                    format: "$%.2f",
                    product.price ?? 0
                )
            )
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(.charcoalBrown)

            Spacer()

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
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
                .frame(width: 15, height: 15)
                .foregroundStyle(
                    isFavorite
                        ? .white
                        : .burntOrange
                )
            }
            .frame(width: 40, height: 40)
            .background(
                isFavorite
                    ? Color.burntOrange
                    : Color.warmIvory
            )
            .clipShape(
                RoundedRectangle(cornerRadius: 8)
            )
        }
    }
    var body: some View {
        VStack(alignment: .leading) {
            imageArea
            textArea
            bottomArea
        }
        .padding(.horizontal, 10)
        .padding(.top, 10)
        .padding(.bottom, 16)
        .background(.white)
        .clipShape(
            RoundedRectangle(cornerRadius: 18)
        )
        .contentShape(Rectangle())
    }
}
