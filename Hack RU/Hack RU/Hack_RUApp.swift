import SwiftUI
import FirebaseCore
import GoogleMaps
import GoogleSignIn

// MARK: - AppDelegate (SDK bootstrapping)
final class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        // 1) Firebase
        FirebaseApp.configure()
        // Sanity log (you'll see "__FIRAPP_DEFAULT" if good)
        print("Firebase default app:", FirebaseApp.app()?.name ?? "nil")

        // 2) Google Maps – using the exact key you already had in your ExplorePage
        GMSServices.provideAPIKey("AIzaSyDsQXRoUbAY4S93Hk8EWZYEYjVq5jIcRHk")

        return true
    }
    
    // Add this method for Google Sign-In
    func application(_ app: UIApplication,
                     open url: URL,
                     options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool {
        return GIDSignIn.sharedInstance.handle(url)
    }
}

@main
struct Hack_RUApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    var body: some Scene {
        WindowGroup {
            AuthenticationView()
                .tint(.blue) // purely visual
        }
    }
}
