import SwiftUI

struct HomePage: View {
    var body: some View {
        TabView {
            HomeRootView()
                .tabItem { Label("Home", systemImage: "house.fill") }

            ExplorePage()
                .tabItem { Label("Explore", systemImage: "mappin.and.ellipse") }

            DiscoverPage()
                .tabItem { Label("Discover", systemImage: "safari") }

            ProfilePage()
                .tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .tint(.blue)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

private struct HomeRootView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(LinearGradient(colors: [.blue.opacity(0.25), .cyan.opacity(0.25)],
                                             startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 140)
                    HStack(spacing: 12) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundStyle(.white)
                        Text("Welcome to RU Eats")
                            .font(.title3.weight(.bold))
                            .foregroundStyle(.white)
                    }
                }
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Quick Tips").font(.headline)
                    GroupBox {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Use Explore to view places on a map/list", systemImage: "mappin.and.ellipse")
                            Label("Check Discover for trending spots", systemImage: "flame.fill")
                            Label("Manage your account in Profile", systemImage: "person.fill")
                        }
                        .font(.subheadline)
                    }
                }
                .padding(.horizontal)

                Spacer(minLength: 0)
            }
            .padding(.top, 12)
            .navigationTitle("Home")
        }
    }
}
