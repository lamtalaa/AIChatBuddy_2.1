//
//  LoginView.swift
//  AIChatBuddy
//
//  Created by Yassine Lamtalaa on 6/13/25.
//

import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isLoading = false

    var body: some View {
        ZStack {
            Image("mainScreenArt")
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("Welcome Back!")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)
                
                VStack(spacing: 20) {
                    TextField("", text: $email, prompt: Text("Email").foregroundColor(.gray))
                        .keyboardType(.emailAddress)
                        .padding()
                        .background(Color.white.opacity(0.9))
                        .foregroundColor(.black)
                        .cornerRadius(12)
                    
                    SecureField("", text: $password, prompt: Text("Password").foregroundColor(.gray))
                        .padding()
                        .background(Color.white.opacity(0.9))
                        .foregroundColor(.black)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 30)
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .padding(.horizontal)
                }
                
                Button {
                    loginUser()
                } label: {
                    if isLoading {
                        ProgressView()
                    } else {
                        Text("Login")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(colors: [Color.pink.opacity(0.85), Color.orange.opacity(0.85)],
                                               startPoint: .topLeading,
                                               endPoint: .bottomTrailing)
                            )
                            .cornerRadius(14)
                    }
                }
                .padding(.horizontal, 30)
                
                Spacer()
            }
            .padding(.top, 80)
        }
    }
    
    private func loginUser() {
        errorMessage = ""
        isLoading = true
        
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            isLoading = false
            if let error = error {
                errorMessage = error.localizedDescription
            } else {
                coordinator.goToModeSelection(isGuest: false)
            }
        }
    }
}
