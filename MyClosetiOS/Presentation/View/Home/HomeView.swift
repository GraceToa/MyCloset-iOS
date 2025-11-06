//
//  HomeView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/11/24.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    var outfitViewModel: OutfitViewModel = .init()
    @ObservedObject var authViewModel: AuthViewModel
    @StateObject var itemVModel = OutifitItemsViewModel()
    @StateObject var imageVModel = ImageViewModel()
    @StateObject var homeVM = HomeViewModel()
    @State var fileManager = OutfitFileManager()
    @State var showBannerOutfit:Bool = false
    @State var bannerData: BannerData = BannerData(title: "", detail: "", type: .Success)
    @State private var isFirstLoadView = false
    let gridItem : [GridItem] = Array(repeating: .init(.flexible()), count: 3)
    
    
    var body: some View {
        NavigationStack(){
            ScrollView{
                VStack {
                    if showBannerOutfit {
                        BannerView(show: $showBannerOutfit, banner: $bannerData)
                    }
                    if outfitViewModel.outfits.count <= 0 {
                        WelcomeView(
                            homeVM: homeVM,
                            showBannerOutfit: $showBannerOutfit,
                            bannerData: $bannerData)
                    } else {
                        VStack{
                            Label("My Outfits", systemImage: "heart.circle.fill")
                                .foregroundStyle(.purple)
                                .font(.title2)
                            VStack(alignment: .leading){
                                ForEach(outfitViewModel.outfits){ outfit in
                                    NavigationLink(destination:
                                                    DetailOutfitView(
                                                        outfitViewModel: outfitViewModel,
                                                        imagesVModel:imageVModel,
                                                        itemsVModel: itemVModel,
                                                        outfit: outfit))
                                    { ZStack {
                                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                                .fill(Color(Constants.colorOne)).frame( width: 350, height: 140)
                                                .shadow(radius: 5)
                                            VStack (alignment: .leading, spacing: 5) {
                                                VStack (alignment: .leading, spacing: -15) {
                                                    HStack(spacing:220){
                                                        Text(outfit.season)
                                                            .font(.custom(Constants.fontTitle, size: 34))
                                                            .foregroundColor(.textTitle)
                                                        Image(systemName: outfit.favourite ? "heart.fill" : "heart")
                                                            .resizable()
                                                            .frame(width: 25, height: 25)
                                                            .foregroundColor(.pink)
                                                    }
                                                    Text("For an ocassion   ")
                                                        .font(.system(size: 16))
                                                        .foregroundColor(.secondary)
                                                    + Text(outfit.ocasion)
                                                        .font(.custom(Constants.fontTitle, size: 34))
                                                        .foregroundColor(.textTitle)
                                                }
                                                
                                                HStack {
                                                    ForEach(outfit.images, id: \.self) { item in
                                                        let i = fileManager.loadImageFromDirectory(fileImage: item) ?? UIImage()
                                                        Image(uiImage: i).resizable().frame(width: 45,height: 45).clipShape(Circle.circle)
                                                    }
                                                }
                                            }
                                            .frame(width: 350, height: 140,alignment: .leading)
                                            .padding(EdgeInsets(top: 5, leading: 30, bottom: 0, trailing: 0))
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                .onAppear {
                    if !isFirstLoadView {
                        homeVM.existImgsDirectory = fileManager.createDirectoryImages().isCreateDir
                        isFirstLoadView = true
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing)  {
                        HStack {
                            NavigationLink(destination:
                                            SearchListView(
                                                outfitViewModel: outfitViewModel,
                                                imagesVModel:imageVModel,
                                                itemsVModel: itemVModel
                                            )
                            )
                            { Image(systemName: "magnifyingglass") }
                            NavigationLink(destination:
                                            CreateOutfitView(
                                                outfitViewModel: outfitViewModel,
                                                homeVModel: homeVM,
                                                showBannerOutfit: $showBannerOutfit,
                                                bannerData: $bannerData))
                            { Image(systemName: "plus") }
                        }
                    }
                    ToolbarItem(placement: .navigationBarLeading) {
                        Menu {
                            NavigationLink(destination:
                                            ProfileView(authViewModel: authViewModel)
                            ) {Label("Profile", systemImage: "person.circle")}
                            
                            Button(action: {
                                //TODO configurations
                            }) {Label("Settings", systemImage: "gear")}
                            
                            Button(role: .destructive, action: {
                                authViewModel.logout()
                            }) {Label("Logout", systemImage: "minus.circle")}
                            
                        } label: {
                            Label("Menu", systemImage: "text.justify.left")
                                .font(.title2)
                        }
                    }
                }
                .customNavigationBar(title: "\(authViewModel.user?.name ?? "Hello")\("'s closet")" )
            }
        }
    }
}

