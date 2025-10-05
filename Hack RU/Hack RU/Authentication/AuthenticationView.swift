import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct AuthenticationView: View {
    @StateObject private var authVM = AuthenticationViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                // Brand / Hero
                VStack(spacing: 8) {
                    Text("RU EATS")
                        .font(.system(size: 40, weight: .heavy, design: .rounded))
                        .kerning(1)
                    Text("Find great food around campus")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)

                // Illustration
                RoundedRectangle(cornerRadius: 24)
                    .fill(LinearGradient(colors: [Color.blue.opacity(0.35), Color.cyan.opacity(0.25)],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(height: 180)
                    .overlay(
                        VStack(spacing: 6) {
                            Image(systemName: "fork.knife.circle.fill")
                                .font(.system(size: 54))
                                .foregroundStyle(.white.opacity(0.95))
                            Text("Eat • Explore • Enjoy")
                                .foregroundStyle(.white.opacity(0.9))
                                .font(.subheadline)
                        }
                    )
                    .padding(.horizontal)

                // Actions
                VStack(spacing: 14) {
                    // Sign In with Email
                    NavigationLink {
                        SignInEmailView()
                    } label: {
                        PrimaryButton(title: "Sign In with Email", systemImage: "envelope.fill")
                    }
                    
                    // Create Account
                    NavigationLink {
                        SignUpEmailView()
                    } label: {
                        SecondaryButton(title: "Create Account", systemImage: "person.badge.plus")
                    }
                    
                    // Google Sign-In Button
                    GoogleSignInButton(viewModel: GoogleSignInButtonViewModel(scheme: .dark, style: .wide)) {
                        authVM.signInWithGoogle()
                    }
                    .disabled(authVM.isLoading)
                }
                .padding(.horizontal)

                Spacer(minLength: 0)

                Text("By continuing you agree to our Terms & Privacy Policy.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 12)
            }
            .padding(.top)
            .background(
                LinearGradient(colors: [.white, Color(.systemGroupedBackground)],
                               startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            )
            .navigationTitle("Welcome")
            .fullScreenCover(isPresented: $authVM.didSignIn) { 
                HomePage() 
            }
            .alert("Sign In Failed", isPresented: .constant(authVM.errorMessage != nil)) {
                Button("OK") { authVM.errorMessage = nil }
            } message: {
                Text(authVM.errorMessage ?? "Unknown error")
            }
            .overlay {
                if authVM.isLoading {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                    ProgressView()
                        .scaleEffect(1.5)
                        .tint(.white)
                }
            }
        }
    }
}

// MARK: - ViewModel for AuthenticationView
@MainActor
final class AuthenticationViewModel: ObservableObject {
    @Published var didSignIn = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func signInWithGoogle() {
        isLoading = true
        Task {
            do {
                _ = try await AuthenticationManager.shared.signInWithGoogle()
                didSignIn = true
            } catch {
                errorMessage = error.localizedDescription
                print("Google Sign-In error:", error)
            }
            isLoading = false
        }
    }
}

// MARK: - Button Styles
private struct PrimaryButton: View {
    let title: String
    var systemImage: String? = nil
    var body: some View {
        HStack(spacing: 10) {
            if let systemImage { Image(systemName: systemImage) }
            Text(title).font(.headline)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, minHeight: 56)
        .background(
            LinearGradient(colors: [Color.blue, Color.blue.opacity(0.85)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .shadow(color: .blue.opacity(0.25), radius: 10, y: 6)
    }
}

private struct SecondaryButton: View {
    let title: String
    var systemImage: String? = nil
    var body: some View {
        HStack(spacing: 10) {
            if let systemImage { Image(systemName: systemImage) }
            Text(title).font(.headline)
        }
        .foregroundStyle(.blue)
        .frame(maxWidth: .infinity, minHeight: 56)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.blue, lineWidth: 2)
                .background(Color.blue.opacity(0.1))
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}