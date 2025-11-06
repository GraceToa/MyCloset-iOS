//
//  DetailOutfitView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/11/24.
//
import SwiftUI

struct DetailOutfitView: View {
    
    var outfitViewModel: OutfitViewModel
    @ObservedObject var imagesVModel: ImageViewModel
    @ObservedObject var itemsVModel: OutifitItemsViewModel
    @State private var fileManager = OutfitFileManager()
    @State var showBannerOutfit:Bool = false
    @State var bannerData: BannerData = BannerData(title: "", detail: "", type: .Success)
    @Bindable var outfit : Outfit
    let gridItem : [GridItem] = Array(repeating: .init(.flexible()), count: 3)

    var body: some View{
            
            ZStack {
                RoundedRectangle(
                    cornerRadius: 20,
                    style: .continuous)
                .fill(Color(Constants.colorOne)
                )
                VStack ( spacing: 10) {
                    if showBannerOutfit {
                        BannerView(show: $showBannerOutfit, banner: $bannerData)
                    }
                    Image("img2")
                        .resizable()
                        .scaledToFit()
                        .frame(width:  130,height:80)
                    VStack (alignment: .leading, spacing: -15) {
                        HStack(spacing:60){
                            Text("Is Amaizing for  ")
                                .font(.system(size: 18))
                                .foregroundColor(.secondary)
                            + Text(outfit.season)
                                .font(.custom(Constants.fontTitle, size: 36))
                                .foregroundColor(.textTitle)
                            Image(systemName: outfit.favourite ? "heart.fill" : "heart")
                                .resizable()
                                .frame(width: 25, height: 25)
                                .foregroundColor(.pink)
                        }
                        Text("For an ocassion   ")
                            .font(.system(size: 18))
                            .foregroundColor(.secondary)
                        + Text(outfit.ocasion)
                            .font(.custom(Constants.fontTitle, size: 36))
                            .foregroundColor(.textTitle)
                        Text("Note: ")
                            .font(.system(size: 18))
                            .foregroundColor(.secondary)
                        + Text(outfit.getNote)
                            .font(.custom(Constants.fontTitle, size: 36))
                            .foregroundColor(.textTitle)
                    }
                    Spacer()
                }
                .padding(
                    EdgeInsets(
                        top: 20,
                        leading: 10,
                        bottom: 20,
                        trailing: 10)
                )
            }
            .frame( width: 350, height: 300)
            .padding(
                EdgeInsets(
                    top: 20,
                    leading: 10,
                    bottom: 20,
                    trailing: 10)
            )

        .navigationBarTitle("My Oufit")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink(destination:
                                EditOutfitView(
                                    outfit: outfit,
                                    outfitViewModel: outfitViewModel,
                                    itemVModel: itemsVModel,
                                    imageVModel: imagesVModel,
                                    showBannerOutfit: $showBannerOutfit,
                                    bannerData: $bannerData)
                ) {
                    Image(systemName: "square.and.pencil")
                        .imageScale(.large)
                }
            }
        }
        LazyVGrid(columns: gridItem, spacing: 10) {
            ForEach(outfit.images, id: \.self) { item in
                let i = fileManager.loadImageFromDirectory(fileImage: item) ?? UIImage()
                Image(uiImage: i)
                    .resizable()
                    .frame(width: 120,height: 120)
                    .clipShape(Circle.circle)
            }
        }
        Spacer()
    }
}


