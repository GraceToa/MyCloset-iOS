//
//  AuthViewModel.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 17/1/25.
//

import Foundation

class AuthViewModel: ObservableObject {
    @Published var user: User?
    @Published var errorMessage: String?
    @Published var isLoggedIn = false
   
    private let authUseCase: AuthUseCaseProtocol
    
    init(authenticationUseCase: AuthUseCaseProtocol = AuthUseCase()) {
        self.authUseCase = authenticationUseCase
        getCurrenUser()
    }
      
    func login(email: String, password: String) {
        authUseCase.signIn(email: email, password: password) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let user):
                    self?.user = user
                    self?.errorMessage = nil
                    self?.isLoggedIn = true
                case .failure(let error):
                    self?.user = nil
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    func register(email: String, password: String) {
        authUseCase.createNewUser(email: email, password: password) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let user):
                    self?.user = user
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    func logout() {
        authUseCase.signOut { [weak self] error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.errorMessage = error.localizedDescription
                    self?.isLoggedIn = true
                } else {
                    self?.user = nil
                    self?.isLoggedIn = false
                }
            }
        }
    }
    
    func getCurrenUser() {
        self.user = authUseCase.getCurrentUser()
    }
}
