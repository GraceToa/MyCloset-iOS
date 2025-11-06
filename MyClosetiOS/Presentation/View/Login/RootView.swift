//
//  RootView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 18/1/25.
//

import SwiftUI
import FirebaseAuth

struct RootView: View {
    
    @StateObject var authViewModel =  AuthViewModel()
    @State private var isCheckingSession = true

    var body: some View {
        Group {
            if isCheckingSession {
                ProgressView("Verificando sesión...")
            } else {
                if authViewModel.isLoggedIn {
                    HomeView(authViewModel: authViewModel)
                } else {
                    SignInView(authViewModel: authViewModel)
                }
            }
        }
        .onAppear {
            checkSession()
        }
    }

    func checkSession() {
        if Auth.auth().currentUser != nil {
            authViewModel.isLoggedIn = true
        } else {
            authViewModel.isLoggedIn = false
        }
        isCheckingSession = false
    }
}
