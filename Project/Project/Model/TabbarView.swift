import SwiftUI

enum AppTab: Hashable {
    case home
    case favorite
}

struct TabbarView: View {

    @State private var selectedTab: AppTab = .home

    @State private var fetchVM = FetchViewModel()
    @State private var favoriteVM = FavoriteViewModel()

    @State private var homeNavigation = NavigationModel()
    @State private var favoriteNavigation = NavigationModel()

    var body: some View {
        @Bindable var homeNavigation = homeNavigation
        @Bindable var favoriteNavigation = favoriteNavigation

        TabView(selection: $selectedTab) {

            NavigationStack(path: $homeNavigation.path) {
                HomeScreen()
                    .navigationDestination(for: Route.self) { route in
                        homeNavigation.destination(with: route)
                    }
            }
            .environment(fetchVM)
            .environment(favoriteVM)
            .environment(homeNavigation)
            .tabItem {
                Label(
                    "Home",
                    systemImage: selectedTab == .home
                        ? "house.fill"
                        : "house"
                )
            }
            .tag(AppTab.home)

            NavigationStack(path: $favoriteNavigation.path) {
                FavoriteScreen()
                    .navigationDestination(for: Route.self) { route in
                        favoriteNavigation.destination(with: route)
                    }
            }
            .environment(fetchVM)
            .environment(favoriteVM)
            .environment(favoriteNavigation)
            .tabItem {
                Label(
                    "Favorite",
                    systemImage: selectedTab == .favorite
                        ? "heart.fill"
                        : "heart"
                )
            }
            .tag(AppTab.favorite)
        }
    }
}

#Preview {
    TabbarView()
}
