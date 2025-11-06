//
//  EditOutfitView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 20/11/24.
//

import SwiftUI
import SwiftData

struct EditOutfitView: View {

    @Environment(\.presentationMode) var presentationMode
    @Bindable var outfit : Outfit
    var outfitViewModel: OutfitViewModel
    @ObservedObject var itemVModel: OutifitItemsViewModel
    @ObservedObject var imageVModel: ImageViewModel
    @Binding var showBannerOutfit: Bool
    @Binding var bannerData: BannerData
   
    var body: some View {
        VStack {
            HeaderStackEdit()
            SeasonOrOcassionView(isEdit: true)
            NoteView(isEdit:true)
            GaleryView(
                selectedImages: $imageVModel.images,
                isEdit:true
            )
            Spacer()
        }
        .navigationTitle("My Closet")
        .padding(EdgeInsets(top: 0, leading: 15, bottom: 10, trailing: 15))
        .onAppear{
            itemVModel.season = outfit.season
            itemVModel.ocassion = outfit.ocasion
            itemVModel.note = outfit.getNote
            itemVModel.favorite = outfit.favourite
            imageVModel.images = imageVModel.getImagesFromDir(paths: outfit.images)
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {               
                    do {
                        let pathsImages = try imageVModel.saveAndGetImages()
                        outfitViewModel.updateOutfitWith(
                            identifier: outfit.identifier,
                            season: itemVModel.season,
                            ocassion: itemVModel.ocassion,
                            note: itemVModel.note,
                            favorite: itemVModel.favorite,
                            pathsImages: pathsImages
                        )
                        bannerData = BannerData(
                            title: "Perfect¡¡",
                            detail: "Has been update your Outfit",
                            type: .Success
                        )
                    }catch {
                        bannerData = BannerData(
                            title: "Ohhhh¡¡",
                            detail: "Has been Error, try again later¡",
                            type: .Success
                        )
                    }
                    showBannerOutfit = true
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Edit")
                        .customTextModifier(
                            font: .title3,
                            colorT: .blue,
                            aligment: .trailing
                        )
                }.disabled(!imageVModel.isEmptyImages)
                Button(action: {
                    outfitViewModel.removeOutfitWith(identifier: outfit.identifier)
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "trash")
                }
            }
        }
        .environmentObject(itemVModel)
        .environmentObject(imageVModel)
    }
}


struct HeaderStackEdit:View {
    var body: some View {
        VStack(spacing: -20){
            Text("Update your Outfit")
                .customTextModifier(
                    font: .custom(Constants.fontTitle, size: 46),
                    colorT:.textTitle,
                    aligment: .center
                )
            Image("img3")
                .resizable()
                .scaledToFit()
                .frame(width: 100,height:90)
                .clipShape(Circle())
        }
    }
}
