import SwiftUI

struct AuthView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @State private var email = ""
    @State private var password = ""
    @State private var isLoginMode = true
    @State private var isLoading = false
    @State private var showAlert = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // App Logo/Title
                VStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text("TodoApp")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text("Stay organized and productive")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 40)
                
                // Input Fields
                VStack(spacing: 16) {
                    TextField("Email", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                    
                    SecureField("Password", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding(.horizontal)
                
                // Action Buttons
                VStack(spacing: 12) {
                    Button(action: handleAuthAction) {
                        HStack {
                            if isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .scaleEffect(0.8)
                            }
                            Text(isLoginMode ? "Sign In" : "Sign Up")
                                .fontWeight(.medium)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(isLoading || email.isEmpty || password.isEmpty)
                    
                    Button(action: {
                        isLoginMode.toggle()
                    }) {
                        Text(isLoginMode ? "Don't have an account? Sign Up" : "Already have an account? Sign In")
                            .font(.footnote)
                            .foregroundColor(.blue)
                    }
                    
                    if isLoginMode {
                        Button("Forgot Password?") {
                            handlePasswordReset()
                        }
                        .font(.footnote)
                        .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
            .navigationTitle("")
            .navigationBarHidden(true)
        }
        .alert("Authentication Error", isPresented: $showAlert) {
            Button("OK") { }
        } message: {
            Text(authManager.authError ?? "An unknown error occurred")
        }
        .onChange(of: authManager.authError) { error in
            if error != nil {
                showAlert = true
                isLoading = false
            }
        }
    }
    
    private func handleAuthAction() {
        isLoading = true
        
        _Concurrency.Task {
            if isLoginMode {
                await authManager.signIn(email: email, password: password)
            } else {
                await authManager.signUp(email: email, password: password)
            }
            
            await MainActor.run {
                isLoading = false
            }
        }
    }
    
    private func handlePasswordReset() {
        guard !email.isEmpty else {
            authManager.authError = "Please enter your email address first"
            showAlert = true
            return
        }
        
        _Concurrency.Task {
            await authManager.resetPassword(email: email)
            
            await MainActor.run {
                if authManager.authError == nil {
                    // Show success message
                    authManager.authError = "Password reset email sent successfully"
                    showAlert = true
                }
            }
        }
    }
}

#Preview {
    AuthView()
        .environmentObject(AuthenticationManager())
}
