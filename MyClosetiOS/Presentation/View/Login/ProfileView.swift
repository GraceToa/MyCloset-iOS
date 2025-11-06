//
//  ProfileView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 18/1/25.
//

import SwiftUI
import PhotosUI

struct ProfileView: View {
    
    @ObservedObject var authViewModel: AuthViewModel
    @State private var profileImage: UIImage? = UIImage(named: "img2")
    @State private var isPickerPresented = false
    
    var body: some View {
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
            
            if let email = authViewModel.user?.email {
                VStack(spacing: 10) {
                    if let name = authViewModel.user?.name {
                        Text(name)
                            .font(.title2)
                            .bold()
                            .foregroundColor(.textTitle)
                    }
                    Text(email)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
        }
        .padding()
        .navigationTitle("Profile")
    }
    
    func separateEmailComponents(email: String) -> String? {
        let components = email.split(separator: "@")
        guard components.count == 2 else {
            return nil
        }
        return String(components[0])
    }
}


