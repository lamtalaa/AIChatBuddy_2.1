//
//  AppCoordinator.swift
//  AIChatBuddy
//
//  Created by Yassine Lamtalaa on 9/29/25.
//


// AppCoordinator.swift
import SwiftUI
import FirebaseAuth

@MainActor
class AppCoordinator: ObservableObject {
    enum Screen: Hashable {
        case main
        case login
        case signUp
        case modeSelection(isGuest: Bool)
        case chat(mode: String, isGuest: Bool)
        case profile
        case history
    }
    
    @Published var path: [Screen] = []

    // Navigation helpers
    func goToMain() {
        path = []
    }
    
    func goToLogin() {
        path.append(.login)
    }
    
    func goToSignUp() {
        path.append(.signUp)
    }
    
    func goToModeSelection(isGuest: Bool) {
        path.append(.modeSelection(isGuest: isGuest))
    }
    
    func goToChat(mode: String, isGuest: Bool) {
        path.append(.chat(mode: mode, isGuest: isGuest))
    }
    
    func goToProfile() {
        path.append(.profile)
    }
    
    func goToHistory() {
        path.append(.history)
    }
    
    func pop() {
        _ = path.popLast()
    }
    
    func popToRoot() {
        path.removeAll()
    }
}
