import Foundation
import FirebaseCore
import FirebaseAuth
import GoogleSignIn

struct AuthDataResultModel {
    let uid: String
    let email: String?
    let photoUrl: String?

    init(user: User) {
        self.uid = user.uid
        self.email = user.email
        self.photoUrl = user.photoURL?.absoluteString
    }
}

final class AuthenticationManager {
    static let shared = AuthenticationManager()
    private init() {}

    // MARK: - Email Auth
    @discardableResult
    func createUser(email: String, password: String) async throws -> AuthDataResultModel {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        return AuthDataResultModel(user: result.user)
    }

    @discardableResult
    func signIn(email: String, password: String) async throws -> AuthDataResultModel {
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        return AuthDataResultModel(user: result.user)
    }

    @discardableResult
    func signInOrCreate(email: String, password: String) async throws -> AuthDataResultModel {
        do {
            return try await signIn(email: email, password: password)
        } catch {
            let ns = error as NSError
            if ns.domain == AuthErrorDomain && ns.code == AuthErrorCode.userNotFound.rawValue {
                _ = try await createUser(email: email, password: password)
                return try await signIn(email: email, password: password)
            }
            throw error
        }
    }
    
    // MARK: - Google Sign-In
    func signInWithGoogle() async throws -> AuthDataResultModel {
        guard let clientID = FirebaseApp.app()?.options.clientID else { 
            throw NSError(domain: "GoogleSignIn", code: -1, userInfo: [NSLocalizedDescriptionKey: "No Firebase client ID found"])
        }
        
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: Application_utility.rootViewController)
        
        let user = result.user
        guard let idToken = user.idToken else {
            throw NSError(domain: "GoogleSignIn", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to get ID token from Google"])
        }
        
        let accessToken = user.accessToken
        let credential = GoogleAuthProvider.credential(withIDToken: idToken.tokenString, 
                                                      accessToken: accessToken.tokenString)
        
        let authResult = try await Auth.auth().signIn(with: credential)
        return AuthDataResultModel(user: authResult.user)
    }

    func signOut() throws {
        GIDSignIn.sharedInstance.signOut()
        try Auth.auth().signOut()
    }

    var currentUserEmail: String? { Auth.auth().currentUser?.email }
    
    var isUserLoggedIn: Bool { Auth.auth().currentUser != nil }
}