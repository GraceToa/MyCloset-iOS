//
//  AuthMock.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/1/25.
//

import SwiftUI
@testable import MyClosetiOS

class AuthMock: AuthUseCaseProtocol {
    
    var shouldSucceed = true
    var mockUser = User(email: "grace@gmail.com", name: "Grace")
    
    func signIn(email: String, password: String, completion: @escaping (Result<MyClosetiOS.User, any Error>) -> Void) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.1) {
            if self.shouldSucceed {
                completion(.success(self.mockUser))
            } else {
                completion(.failure(NSError(domain: "AuthError", code: 1, userInfo: [NSLocalizedDescriptionKey: "Sign In Failed"])))
            }
        }        
    }
    
    func createNewUser(email: String, password: String, completion: @escaping (Result<MyClosetiOS.User, any Error>) -> Void) {
        if shouldSucceed {
            completion(.success(mockUser))
        } else {
            completion(.failure(NSError(domain: "AuthError", code: 1, userInfo: [NSLocalizedDescriptionKey: "Registration Failed"])))
        }
    }
    
    func signOut(completion: @escaping (Error?) -> Void) {
        if shouldSucceed {
            completion(nil)
        } else {
            completion(NSError(domain: "AuthError", code: 1, userInfo: [NSLocalizedDescriptionKey: "Sign Out Failed"]))
        }
    }
    
    func getCurrentUser() -> MyClosetiOS.User? {
        return shouldSucceed ? mockUser : nil
    }
    
}
