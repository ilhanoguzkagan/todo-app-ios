import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    
    var body: some View {
        Group {
            if authManager.isAuthenticated {
                TaskListView()
            } else {
                AuthView()
            }
        }
        .onAppear {
            authManager.configureFirebaseStateDidChange()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthenticationManager())
        .environmentObject(RevenueCatManager())
}