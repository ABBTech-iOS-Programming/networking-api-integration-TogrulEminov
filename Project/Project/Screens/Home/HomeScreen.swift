import SwiftUI

struct HomeScreen: View {
    @Environment(FetchViewModel.self) private var vm

    var body: some View {
        @Bindable var vm = vm

        ScrollView(
            .vertical,
            showsIndicators: false
        ) {
            VStack(
                alignment: .leading,
                spacing: 20
            ) {
                BannerView()

                CategoryContainer()

                SearchBox(
                    searchText: $vm.searchText
                )

                CardsContainer()
            }
            .padding()
        }
        .background(.softIvory)
        .task {
            await vm.loadInitialData()
        }
        .refreshable {
            await vm.loadInitialData()
        }
    }
}
