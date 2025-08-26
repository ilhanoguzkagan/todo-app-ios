import Foundation
import Firebase
import FirebaseAuth

class AuthenticationManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    @Published var authError: String?
    
    private var authStateListener: AuthStateDidChangeListenerHandle?
    
    init() {
        configureFirebaseStateDidChange()
    }
    
    deinit {
        if let listener = authStateListener {
            Auth.auth().removeStateDidChangeListener(listener)
        }
    }
    
    func configureFirebaseStateDidChange() {
        authStateListener = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.currentUser = user
                self?.isAuthenticated = user != nil
            }
        }
    }
    
    // MARK: - Sign In
    func signIn(email: String, password: String) async {
        do {
            let authResult = try await Auth.auth().signIn(withEmail: email, password: password)
            DispatchQueue.main.async {
                self.currentUser = authResult.user
                self.isAuthenticated = true
                self.authError = nil
            }
        } catch {
            DispatchQueue.main.async {
                self.authError = error.localizedDescription
                self.isAuthenticated = false
            }
        }
    }
    
    // MARK: - Sign Up
    func signUp(email: String, password: String) async {
        do {
            let authResult = try await Auth.auth().createUser(withEmail: email, password: password)
            DispatchQueue.main.async {
                self.currentUser = authResult.user
                self.isAuthenticated = true
                self.authError = nil
            }
        } catch {
            DispatchQueue.main.async {
                self.authError = error.localizedDescription
                self.isAuthenticated = false
            }
        }
    }
    
    // MARK: - Sign Out
    func signOut() {
        do {
            try Auth.auth().signOut()
            DispatchQueue.main.async {
                self.currentUser = nil
                self.isAuthenticated = false
                self.authError = nil
            }
        } catch {
            DispatchQueue.main.async {
                self.authError = error.localizedDescription
            }
        }
    }
    
    // MARK: - Password Reset
    func resetPassword(email: String) async {
        do {
            try await Auth.auth().sendPasswordReset(withEmail: email)
            DispatchQueue.main.async {
                self.authError = nil
            }
        } catch {
            DispatchQueue.main.async {
                self.authError = error.localizedDescription
            }
        }
    }
}