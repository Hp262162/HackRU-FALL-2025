//
//  ContentView.swift
//  Hack RU
//
//  Created by Sai Nimish Bazar on 10/4/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {

                    // Title
                    VStack(spacing: 8) {
                        Text("Hack RU")
                            .font(.system(size: 40, weight: .heavy, design: .rounded))
                            .kerning(1)
                        Text("Campus food finder — fast, friendly, and student-focused")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 12)

                    // Hero card (purely visual)
                    RoundedRectangle(cornerRadius: 24)
                        .fill(
                            LinearGradient(
                                colors: [.blue.opacity(0.35), .cyan.opacity(0.25)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 180)
                        .overlay(
                            VStack(spacing: 6) {
                                Image(systemName: "fork.knife.circle.fill")
                                    .font(.system(size: 56))
                                    .foregroundStyle(.white)
                                Text("Eat • Explore • Enjoy")
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.95))
                            }
                        )
                        .padding(.horizontal)

                    // Quick actions (UI-only — safe anywhere)
                    VStack(spacing: 12) {
                        NavigationLink {
                            AuthenticationView()
                        } label: {
                            PrimaryActionRow(
                                title: "Go to Sign In",
                                subtitle: "Continue with your email",
                                symbol: "envelope.fill"
                            )
                        }

                        NavigationLink {
                            HomePage()
                        } label: {
                            PrimaryActionRow(
                                title: "Open Home",
                                subtitle: "Jump into tabs (Explore, Discover, Profile)",
                                symbol: "house.fill"
                            )
                        }
                    }
                    .padding(.horizontal)

                    // Info
                    GroupBox {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Explore shows map/list UI for places", systemImage: "mappin.and.ellipse")
                            Label("Discover highlights trending spots", systemImage: "flame.fill")
                            Label("Profile has account options", systemImage: "person.fill")
                        }
                        .font(.subheadline)
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 8)
                }
                .padding(.bottom, 16)
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Welcome")
        }
    }
}

// MARK: - Reusable UI rows

private struct PrimaryActionRow: View {
    let title: String
    let subtitle: String
    let symbol: String

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue.opacity(0.15))
                Image(systemName: symbol)
                    .foregroundStyle(.blue)
                    .font(.title3)
            }
            .frame(width: 50, height: 50)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 14)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.black.opacity(0.06), lineWidth: 1)
        )
    }
}

#Preview {
    ContentView()
}
