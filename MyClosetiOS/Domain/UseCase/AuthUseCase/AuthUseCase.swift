//
//  AuthUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 17/1/25.
//

import Foundation

protocol AuthUseCaseProtocol {
    func signIn(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void)
    func createNewUser(email: String, password: String, completion: @escaping (Result<User,Error>) -> Void)
    func signOut(completion: @escaping (Error?) -> Void)
    func getCurrentUser() -> User?
}

struct AuthUseCase: AuthUseCaseProtocol {
    
    private let authFirebaseDatasource: AuthFirebaseServiceProtocol
   
    init(authFirebaseDatasource: AuthFirebaseServiceProtocol = AuthFirebaseService()) {
        self.authFirebaseDatasource = authFirebaseDatasource
    }
    
    func signIn(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        authFirebaseDatasource.signIn(email: email, password: password, completion: completion)
    }
    
    func createNewUser(email: String, password: String, completion: @escaping (Result<User,Error>) -> Void) {
        authFirebaseDatasource.register(email: email, password: password, completion: completion)
    }
    
    func signOut(completion: @escaping (Error?) -> Void) {
        authFirebaseDatasource.signOut(completion: completion)
    }
    
    func getCurrentUser() -> User? {
        authFirebaseDatasource.getCurrentUser()
    }
  
}
