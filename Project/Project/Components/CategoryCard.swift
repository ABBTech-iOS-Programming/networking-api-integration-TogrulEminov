import SwiftUI

struct CategoryCard: View {
    var category: String
    var isSelected: Bool
    var action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Text(category)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(
                    isSelected ? .white : .charcoalBrown
                )
                .textCase(.uppercase)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 22)
        .frame(minWidth: 74, minHeight: 38)
        .background(
            isSelected ? Color.burntOrange : Color.warmIvory
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 19)
        )
    }
}

#Preview {
    CategoryCard(
        category: "Beauty",
        isSelected: true,
        action: {}
    )
}
