//
//  AuthViewModelTests.swift
//  MyClosetiOSTests
//
//  Created by Grace Toa on 19/1/25.
//

import XCTest
@testable import MyClosetiOS


final class AuthViewModelTests: XCTestCase {
    
    var authViewModel: AuthViewModel!
    var authMock: AuthMock!

    override func setUpWithError() throws {
        authMock = AuthMock()
        authViewModel = AuthViewModel(authenticationUseCase: authMock)
    }

    override func tearDownWithError() throws {
        authViewModel = nil
    }

    func testSignIn() {
        let email = "grace@gmail.com"
        let password = "123456"
        
        authMock.shouldSucceed = true

        authViewModel.login(email: email, password:password )
        
        XCTAssertEqual(authViewModel.user?.email, authMock.mockUser.email)
        XCTAssertNil(authViewModel.errorMessage)
    }
    
    func testSignInFailure() {
        authMock.shouldSucceed = false
        
        let expectation = self.expectation(description: "SignIn should fail")

        authViewModel.login(email: "luc@gmail.com", password:"123456" )
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            XCTAssertNil(self.authViewModel.user, "El usuario no debería estar autenticado")
            XCTAssertEqual(self.authViewModel.errorMessage, "Sign In Failed", "El mensaje de error no coincide")
            expectation.fulfill()
        }

        waitForExpectations(timeout: 1)
    }
    
    func testSignOut() {
        authMock.shouldSucceed = true
        
        let expectation = self.expectation(description: "SignOut should succeed")
        
        authViewModel.logout()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertNil(self.authViewModel.errorMessage, "El mensaje de error debería ser nil")
           XCTAssertNil(self.authViewModel.user, "El usuario debería ser nil tras cerrar sesión")
           XCTAssertFalse(self.authViewModel.isLoggedIn, "El estado de sesión debería ser False")
           expectation.fulfill()
           }

        waitForExpectations(timeout: 1)
    }

    func testSignOutFailure() {
        authMock.shouldSucceed = false
        
        let expectation = self.expectation(description: "SignOut should failed")
        
        authViewModel.logout()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertEqual(self.authViewModel.errorMessage, "Sign Out Failed", "El mensaje de error no coincide")
            XCTAssertNotNil(self.authViewModel.user, "El usuario NO debería ser nil si falla cerrar sesión")
            XCTAssertTrue(self.authViewModel.isLoggedIn, "El estado de sesión debería ser True si falla el cierre de sesión")
               expectation.fulfill()
           }

        waitForExpectations(timeout: 1)
    }


}
