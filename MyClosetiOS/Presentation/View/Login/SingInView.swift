//
//  LoginView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/11/24.
//

import SwiftUI

struct SignInView: View {
    
    @ObservedObject var authViewModel: AuthViewModel
    @State private var email: String = ""
    @State private var password: String = ""
    
    var body: some View {
        
        NavigationView {
            VStack(spacing: 30) {
                VStack {
                    Image("img4")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 155, height: 175)
                        .foregroundColor(.black)
                    
                    Text("Welcome ")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.textTitle)
                    
                    Text("to MyCloset")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.textTitle.opacity(0.8))
                        .padding(.horizontal, 30)
                }
                VStack(spacing: 20) {
                    TextField("Email Address", text: $email)
                        .padding()
                        .background(Color.three.opacity(0.04))
                        .cornerRadius(10)
                        .foregroundColor(.black)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color.three.opacity(0.04))
                        .cornerRadius(10)
                        .foregroundColor(.black)
                    
                    Button(action: {
                        authViewModel.login(email: email, password: password)
                    }) {
                        Text("Login")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.two)
                            .cornerRadius(10)
                    }
                    .padding(.top, 10)
                    
                    if let messageError = authViewModel.errorMessage {
                        Text(messageError)
                            .font(.italic(Font.title3)())
                            .foregroundColor(.red)
                            .padding(.top, 20)
                    }
                    
                    HStack {
                        Button(action: {
                            // Forgot Password action
                        }) {
                            Text("Forgot Password")
                                .font(.footnote)
                                .foregroundColor(.three.opacity(0.7))
                        }
                        
                        Text("|").font(.footnote).foregroundColor(.gray.opacity(0.7))
                        
                        NavigationLink(
                            destination:SignUpView(authViewModel: authViewModel)
                        ){
                            Text("Register")
                                .font(.footnote)
                                .foregroundColor(.three.opacity(0.7))
                        }
                    }
                    .padding(.top, 10)
                }
                .padding(EdgeInsets(top: 0, leading: 30, bottom: 0, trailing: 30))
                
            }
            .padding(.top,-100)
        }

    }
}


#Preview {
    SignInView(authViewModel: AuthViewModel())
}

