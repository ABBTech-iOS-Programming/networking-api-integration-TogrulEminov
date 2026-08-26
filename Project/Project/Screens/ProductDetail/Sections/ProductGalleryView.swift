import SDWebImageSwiftUI
import SwiftUI

struct ProductGalleryView: View {
    let images: [String]

    @Binding var selectedIndex: Int

    var body: some View {
        VStack(spacing: 12) {

            TabView(selection: $selectedIndex) {
                ForEach(images.indices, id: \.self) { index in
                    WebImage(
                        url: URL(string: images[index])
                    ) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 258)
                    .background(.warmIvory)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 24)
                    )
                    .tag(index)
                }
            }
            .tabViewStyle(
                .page(indexDisplayMode: .never)
            )
            .frame(height: 258)

            HStack(spacing: 8) {
                ForEach(images.indices, id: \.self) { index in
                    Capsule()
                        .fill(
                            selectedIndex == index
                                ? Color.burntOrange
                                : Color.gray.opacity(0.35)
                        )
                        .frame(
                            width: selectedIndex == index ? 30 : 8,
                            height: 8
                        )
                }
            }
            .animation(
                .easeInOut(duration: 0.25),
                value: selectedIndex
            )
        }
    }
}
