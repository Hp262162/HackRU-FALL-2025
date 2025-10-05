//
//  ProfilePage.swift
//  Hack RU
//

import SwiftUI

struct ProfilePage: View {
    @AppStorage("app_is_dark_mode") private var isDarkMode: Bool = false
    var body: some View {
        NavigationStack {
            List {
                // Header card
                Section {
                    HStack(spacing: 16) {
                        ZStack {
                            Circle().fill(LinearGradient(colors: [.blue, .cyan], startPoint: .top, endPoint: .bottom))
                            Image(systemName: "person.fill")
                                .foregroundStyle(.white)
                                .font(.title2)
                        }
                        .frame(width: 56, height: 56)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Signed in with Email")
                                .font(.headline)
                            Text("Manage your account and preferences")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }

                Section(header: Text("Account")) {
                    Label("Edit Profile", systemImage: "pencil")
                    Label("Privacy & Security", systemImage: "lock.shield")
                }

                Section(header: Text("Support")) {
                    NavigationLink(destination: HelpCenterView()) {
                        Label("Help Center", systemImage: "questionmark.circle")
                    }
                    Label("Contact Us", systemImage: "envelope")
                }



                Section {
                    Button(role: .destructive) {
                        do {
                            try AuthenticationManager.shared.signOut()
                            // Return to AuthenticationView as the new root
                            UIApplication.shared.firstKeyWindow?.rootViewController = UIHostingController(
                                rootView: AuthenticationView()
                                    .preferredColorScheme(isDarkMode ? .dark : .light)
                            )
                            UIApplication.shared.firstKeyWindow?.makeKeyAndVisible()
                        } catch {
                            print("Sign out error: \(error)")
                        }
                    } label: {
                        Label("Log Out", systemImage: "arrow.backward.circle")
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Profile")
        }
    }
}

private struct HelpCenterView: View {
    // Theme used only for this page
    private enum HelpAppColor {
        static let accent = Color.blue
        static let bgTop = Color(.systemBackground)
        static let bgBottom = Color(.secondarySystemBackground)
        static let cardFill = Color(.secondarySystemBackground)
    }

    // Sample data for the bar chart
    private let barHeights: [CGFloat] = [50, 140, 100, 160, 90, 130]
    private let barLabels: [String] = ["M", "T", "W", "T", "F", "S"]

    var body: some View {
        ZStack(alignment: .top) {
            LinearGradient(
                gradient: Gradient(colors: [HelpAppColor.bgTop, HelpAppColor.bgBottom]),
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    diagnostic
                    trending
                    nearYou
                }
                .padding(.top, 8)
            }
        }
        .navigationTitle("Help Center")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Sections (Help Center)
private extension HelpCenterView {
    var header: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .center) {
                Text("RUEATS Support")
                    .font(.system(size: 28, weight: .heavy, design: .rounded))
                Spacer()
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 36, height: 36)
                    Image(systemName: "questionmark.circle.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal)

            // Quick-help chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    HelpTagChip(title: "Account", systemName: "person.fill")
                    HelpTagChip(title: "Payments", systemName: "creditcard.fill")
                    HelpTagChip(title: "Orders", systemName: "takeoutbag.and.cup.and.straw.fill")
                    HelpTagChip(title: "Map", systemName: "mappin.and.ellipse")
                }
                .padding(.horizontal)
            }
        }
    }

    var diagnostic: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("This Week")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("App Usage")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal)

            HStack(alignment: .bottom, spacing: 14) {
                ForEach(barHeights.indices, id: \.self) { i in
                    VStack(spacing: 8) {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(
                                LinearGradient(colors: [HelpAppColor.accent.opacity(0.85), HelpAppColor.accent.opacity(0.35)], startPoint: .top, endPoint: .bottom)
                            )
                            .frame(width: 22, height: barHeights[i])
                            .shadow(color: HelpAppColor.accent.opacity(0.25), radius: 6, y: 4)

                        Text(barLabels[i])
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal)
            .frame(height: 170)
            .background(
                RoundedRectangle(cornerRadius: 16).fill(.ultraThinMaterial)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16).strokeBorder(Color.black.opacity(0.05), lineWidth: 1)
            )
            .padding(.horizontal)
        }
    }

    var trending: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Popular Topics")
                    .font(.title3).bold()
                Spacer()
                Button(action: {}) {
                    HStack(spacing: 4) {
                        Text("See all").font(.subheadline)
                        Image(systemName: "chevron.right").font(.caption)
                    }
                }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
            }
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    HelpTrendingCard(title: "Reset Password", subtitle: "Security", imageSystem: "lock.fill")
                    HelpTrendingCard(title: "Update Email", subtitle: "Account", imageSystem: "envelope.fill")
                    HelpTrendingCard(title: "Location Access", subtitle: "Privacy", imageSystem: "location.fill")
                }
                .padding(.horizontal)
            }
        }
    }

    var nearYou: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Guides")
                .font(.title3).bold()
                .padding(.horizontal)

            VStack(spacing: 14) {
                HelpNearYouCard(title: "How to sign in", detail: "Step-by-step", icon: "person.crop.circle")
                HelpNearYouCard(title: "Enable maps", detail: "Location + permissions", icon: "mappin.and.ellipse")
                HelpNearYouCard(title: "Contact support", detail: "Email team", icon: "envelope")
            }
            .padding(.horizontal)
        }
    }
}

// MARK: - Components (Help Center)
private struct HelpTagChip: View {
    var title: String
    var systemName: String
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: systemName).font(.caption)
            Text(title).font(.caption).fontWeight(.medium)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(.ultraThinMaterial)
        .overlay(
            RoundedRectangle(cornerRadius: 20).stroke(Color.black.opacity(0.06), lineWidth: 1)
        )
        .cornerRadius(20)
    }
}

private struct HelpTrendingCard: View {
    var title: String
    var subtitle: String
    var imageSystem: String
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(colors: [Color(.systemGray5), Color(.systemGray4)], startPoint: .top, endPoint: .bottom))
                    .frame(width: 160, height: 140)
                    .overlay(
                        Image(systemName: imageSystem)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 64)
                            .foregroundStyle(.secondary)
                    )
                LinearGradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.25)], startPoint: .top, endPoint: .bottom)
                    .frame(height: 48)
                    .cornerRadius(16)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline).lineLimit(1)
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
            .padding(.horizontal, 2)
        }
    }
}

private struct HelpNearYouCard: View {
    var title: String
    var detail: String
    var icon: String
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.ultraThinMaterial)
                    .frame(width: 72, height: 72)
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(.secondary)
            }
            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.headline)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundStyle(.secondary)
        }
        .padding(12)
        .background(RoundedRectangle(cornerRadius: 16).fill(.ultraThinMaterial))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.black.opacity(0.05), lineWidth: 1))
        .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
    }
}

#Preview {
    ProfilePage()
}

extension UIApplication {
    var firstKeyWindow: UIWindow? {
        connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first
    }
}
