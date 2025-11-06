//
//  AuthFirebaseDataSource.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 17/1/25.
//

import Foundation
import FirebaseAuth

protocol AuthFirebaseServiceProtocol {
    func signIn(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void)
    func register(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void)
    func signOut(completion: @escaping (Error?) -> Void)
    func getCurrentUser() -> User?
}

final class AuthFirebaseService: AuthFirebaseServiceProtocol {
    
    func signIn(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
            } else if let user = result?.user {
                let name = self.getNameUser(email: email)
                completion(.success(User(email: user.email ?? "", name: name ?? "")))
            }
        }
    }
    
    func register(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
            } else if let user = result?.user {
                let name = self.getNameUser(email: email)
                completion(.success(User( email: user.email ?? "", name: name ?? "")))
            }
        }
    }
    
    func signOut(completion: @escaping (Error?) -> Void) {
        do {
            try Auth.auth().signOut()
            completion(nil)
        } catch {
            completion(error)
        }
    }
    
    func getCurrentUser() -> User? {
        guard let email = Auth.auth().currentUser?.email else {
            return nil
        }
        guard let name = getNameUser(email: email) else {
            return nil
        }
        return .init(email: email, name: name)
    }
    
    private func getNameUser(email:String) -> String? {
        let components = email.split(separator: "@")
        guard components.count == 2 else {
            return nil
        }
        return String(components[0]).capitalized
    }
}
