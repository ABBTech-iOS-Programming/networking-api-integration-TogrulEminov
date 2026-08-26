import SwiftUI

struct BannerView: View {

    private var badgeView: some View {
        Text("20% OFF")
            .font(.system(size: 14, weight: .medium))
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
            .background(.burntOrange)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var contentView: some View {
        VStack(alignment: .leading, spacing: 0) {

            Text("Good morning")
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(.warmTaupe)

            Text("Find your next favorite\nproduct")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(.white)
                .padding(.top, 8)

            Text("Fresh picks for you")
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.softPeach)
                .padding(.top, 12)
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {

            contentView

            badgeView
                .padding(.top, 4)
        }
        .padding(.horizontal, 22)
        .padding(.vertical, 20)
        .frame(
            maxWidth: .infinity,
            minHeight: 145,
            alignment: .leading
        )
        .background(.darkBrown)
        .clipShape(
            RoundedRectangle(cornerRadius: 22)
        )
    }
}

#Preview {
    BannerView()
        .padding()
}
