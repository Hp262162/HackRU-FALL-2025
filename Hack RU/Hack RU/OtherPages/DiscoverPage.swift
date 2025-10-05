//
//  DiscoverPage.swift
//  Hack RU
//

import SwiftUI

struct DiscoverPage: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    DiscoverSection(title: "Trending Now", items: trendingPlaces, icon: "flame.fill", iconColor: .orange)
                    DiscoverSection(title: "Most Loved by Students", items: studentFavorites, icon: "heart.fill", iconColor: .red)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Discover")
        }
    }
}

// Sample data
private let trendingPlaces = ["Henry’s Diner", "Mei Mei", "Cafe Sol", "Rutgers Food Court"]
private let studentFavorites = ["Red Pine", "Busch Dining Hall", "Cook Cafe", "Kite+Key Coffee Bar"]

private struct DiscoverSection: View {
    let title: String
    let items: [String]
    let icon: String
    var iconColor: Color = .orange

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon).foregroundStyle(iconColor)
                Text(title).font(.headline)
            }
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(items, id: \.self) { item in
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.ultraThinMaterial)
                        .overlay(
                            VStack(alignment: .leading, spacing: 6) {
                                Text(item)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.primary)
                                Label("0.3 mi • Open", systemImage: "clock")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(12)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.black.opacity(0.06), lineWidth: 1)
                        )
                        .frame(height: 90)
                }
            }
        }
    }
}

#Preview {
    DiscoverPage()
}
