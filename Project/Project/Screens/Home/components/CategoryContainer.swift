import SwiftUI

struct CategoryContainer: View {

    @Environment(FetchViewModel.self) private var vm

    @ViewBuilder
    private var content: some View {
        switch vm.categoryState {

        case .idle:
            EmptyView()

        case .loading:
            ProgressView()
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)

        case .loaded:
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(alignment: .center, spacing: 10) {

                    CategoryCard(
                        category: "All",
                        isSelected: vm.selectedCategory == nil
                    ) {
                        Task {
                            await vm.selectCategory(nil)
                        }
                    }

                    ForEach(vm.categories, id: \.self) { item in
                        CategoryCard(
                            category: item,
                            isSelected: vm.selectedCategory == item
                        ) {
                            Task {
                                await vm.selectCategory(item)
                            }
                        }
                    }
                }
            }

        case .empty:
            ContentUnavailableView(
                "No Categories",
                systemImage: "square.grid.2x2",
                description: Text("There are no categories to display.")
            )

        case .error(let message):
            ContentUnavailableView {
                Label(
                    "Something went wrong",
                    systemImage: "exclamationmark.triangle"
                )
            } description: {
                Text(message)
            } actions: {
                Button("Retry") {
                    Task {
                        await vm.loadCategories()
                    }
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }

    var body: some View {
        content
    }
}
