//
//  MainView.swift
//  AIChatBuddy
//
//  Created by Yassine Lamtalaa on 6/15/25.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var coordinator: AppCoordinator

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            ZStack {
                Image("mainScreenArt")
                    .resizable()
                    .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    Image("myAppIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .shadow(radius: 10)
                    
                    Text("AI ChatBuddy")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .shadow(radius: 5)
                    
                    Text("Playful AI that roasts, compliments & surprises you.")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Spacer()
                    
                    VStack(spacing: 16) {
                        GoogleSignInButtonView(coordinator: _coordinator)
                        
                        Button {
                            coordinator.goToLogin()
                        } label: {
                            Text("Login")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    LinearGradient(colors: [Color.pink, Color.orange],
                                                   startPoint: .topLeading,
                                                   endPoint: .bottomTrailing)
                                )
                                .foregroundColor(.white)
                                .cornerRadius(14)
                                .shadow(radius: 5)
                        }
                        
                        Button {
                            coordinator.goToSignUp()
                        } label: {
                            Text("Sign Up")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    LinearGradient(colors: [Color.blue, Color.purple],
                                                   startPoint: .topLeading,
                                                   endPoint: .bottomTrailing)
                                )
                                .foregroundColor(.white)
                                .cornerRadius(14)
                                .shadow(radius: 5)
                        }
                        
                        Button {
                            coordinator.goToModeSelection(isGuest: true)
                        } label: {
                            Text("Continue as Guest")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.gray.opacity(0.3))
                                .background(.regularMaterial)
                                .foregroundColor(.white)
                                .cornerRadius(14)
                                .shadow(radius: 3)
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial) // Glass panel behind buttons
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.25), radius: 10, x: 0, y: 5)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
                    .padding(.horizontal)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationDestination(for: AppCoordinator.Screen.self) { screen in
                switch screen {
                case .login:
                    LoginView(coordinator: _coordinator)
                case .signUp:
                    SignUpView(coordinator: _coordinator)
                case .modeSelection(let isGuest):
                    ModeSelectionView(coordinator: coordinator, isGuest: isGuest)
                case .chat(let mode, let isGuest):
                    ChatView(viewModel: ChatViewModel(mode: mode), coordinator: _coordinator, isGuest: isGuest)
                case .profile:
                    ProfileViewRepresentable(coordinator: _coordinator)
                case .history:
                    HistoryViewRepresentable(coordinator: _coordinator)
                case .main:
                    MainView()
                }
            }
        }
    }
}
