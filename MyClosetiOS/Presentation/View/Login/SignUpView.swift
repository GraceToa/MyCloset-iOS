//
//  SignUpView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/1/25.
//

import SwiftUI

struct SignUpView: View {
    
    @ObservedObject var authViewModel: AuthViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var profileImage: UIImage? = nil
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showSuccessMessage = false
    @State private var isPickerPresented = false
    
    var body: some View {
        
        VStack {
            VStack {
                Text("Sign up ")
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
                ZStack {
                    if let profileImage = profileImage {
                        Image(uiImage: profileImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.gray, lineWidth: 2))
                            .shadow(radius: 5)
                    }else {
                        Circle()
                            .fill(Color.three.opacity(0.2))
                            .frame(width: 120, height: 120)
                            .overlay(Text("Add photo").font(.caption))
                    }
                }
                .onTapGesture {
                    isPickerPresented = true
                }
                .padding(.top,30)
                .sheet(isPresented: $isPickerPresented) {
                    ImagePicker(image: $profileImage)
                }
                
                VStack(spacing: 15) {
                    TextField("Name", text: $name)
                        .padding()
                        .background(Color.three.opacity(0.04))
                        .cornerRadius(10)
                        .foregroundColor(.black)
                    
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
                }
                .padding(.horizontal, 30)
                
                Button(action: {
                    authViewModel.register(email: email, password: password)
                    showSuccessMessage = true
                }) {
                    Text("Register")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.two)
                        .cornerRadius(10)
                }
                .padding(.horizontal, 30)
                .padding(.top, 10)
                
                if let messageError = authViewModel.errorMessage {
                    Text(messageError)
                        .bold()
                        .font(.body)
                        .foregroundColor(.red)
                        .padding(.top, 20)
                }
                
                Spacer()
            }
            .padding()
        }
        .alert(isPresented: $showSuccessMessage) {
            Alert(
                title: Text("Registration Successful"),
                message: Text("The user has been registered successfully."),
                dismissButton: .default(Text("OK"), action: {
                    presentationMode.wrappedValue.dismiss()
                })
            )}
        .padding(.top,25)
    }
}

struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView(authViewModel: AuthViewModel())
    }
}
