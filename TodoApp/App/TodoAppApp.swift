import SwiftUI
import Firebase
// import RevenueCat // Temporarily commented out

@main
struct TodoAppApp: App {
    let persistenceController = PersistenceController.shared
    
    init() {
        // Configure Firebase
        FirebaseApp.configure()
        
        // Configure RevenueCat - Temporarily commented out until Apple Developer account is ready
        // Purchases.logLevel = .debug
        // Purchases.configure(withAPIKey: "your_revenuecat_public_key_here")
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(AuthenticationManager())
                .environmentObject(RevenueCatManager()) // Using placeholder version
        }
    }
}