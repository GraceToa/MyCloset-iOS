//
//  AddOutfitView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/11/24.
//

import SwiftUI
import SwiftData
import PhotosUI

struct CreateOutfitView: View {
    
    var outfitViewModel: OutfitViewModel
    @ObservedObject var homeVModel: HomeViewModel
    @ObservedObject var itemVModel = OutifitItemsViewModel()
    @ObservedObject var imageVModel = ImageViewModel()
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.modelContext) var modelContext
    @Binding var showBannerOutfit: Bool
    @Binding var bannerData: BannerData
    
    var body: some View {
        VStack() {
            HeaderStack()
            SeasonOrOcassionView(isEdit: false)
            NoteView(isEdit: false)
            GaleryView(
                selectedImages: $imageVModel.images,
                isEdit: false
            )
            Spacer()
            .onDisappear(){
                homeVModel.isScaledImageStartCOView = false
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing)  {
                Button(action: {
                    if homeVModel.existImgsDirectory {
                        do {
                            let pathsImages = try imageVModel.saveAndGetImages()
                            bannerData = BannerData(
                                title: "Amaizing",
                                detail: "Has been save Outfit OK",
                                type: .Success
                            )
                            outfitViewModel.createOutfitWith(
                                season: itemVModel.season,
                                ocassion: itemVModel.ocassion,
                                note: itemVModel.note,
                                favourite: itemVModel.favorite,
                                images: pathsImages,
                                clothes: []
                            )
                        }catch {
                            bannerData = BannerData(
                                title: "Error to create Outfit",
                                detail: "",
                                type: .Warning
                            )
                        }
                    }
                   
                    showBannerOutfit = true
                    presentationMode.wrappedValue.dismiss()
                }){
                    Text("Done")
                        .customTextModifier(
                            font: .title3,
                            colorT: .blue,
                            aligment: .trailing
                        )
                }
                .disabled(!imageVModel.isEmptyImages)
                .disabled(itemVModel.season.isEmpty)
                .disabled(itemVModel.ocassion.isEmpty)
            }
        }
        .padding(
            EdgeInsets(
                top: 0,
                leading: 15,
                bottom: 10,
                trailing: 15
            )
        )
        .environmentObject(itemVModel)
        .environmentObject(imageVModel)
    }
}

struct HeaderStack:View {
    var body: some View {
        VStack(spacing: -20){
            Text("Vamos a crear un Outfit")
                .customTextModifier(
                    font: .custom(Constants.fontTitle, size: 46),
                    colorT:.textTitle,
                    aligment: .center
                )
            Image("img3")
                .resizable()
                .scaledToFit()
                .frame(width: 100,height:90)
                .clipShape(Circle()
                )
        }
    }
}

