//
//  GaleryView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/11/24.
//
import SwiftUI
import SwiftData
import PhotosUI

struct GaleryView: View {
    
    @EnvironmentObject var itemsVModel: OutifitItemsViewModel
    @EnvironmentObject var imagesVModel: ImageViewModel
    @State var photoSelection: PhotosPickerItem?
    @State private var selectedItems: [PhotosPickerItem] = []
    @Binding var selectedImages: [UIImage]
    @State private var isFavorite:Bool = false
    @State var isEdit:Bool
    let gridItem : [GridItem] = Array(repeating: .init(.flexible()), count: 3)
    
    var body: some View {
        VStack{
            HStack(spacing: 20) {
                PhotosPicker(
                    selection: $selectedItems,
                    maxSelectionCount: 7,
                    matching: .images) {
                    Label("Choose your clothes", systemImage: "camera.fill")
                        .customLabelModifier(
                            font:.title2,
                            textColor:.textTitle,
                            iconColor:.blue ,
                            fontSize: 24)
                }
                .onChange(of: selectedItems) { newItems in
                    Task {
                        await loadImages(from: newItems)
                    }
                }
                Button(action: {
                    isFavorite.toggle()
                    itemsVModel.favorite = isFavorite
                }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .resizable()
                        .frame(width: 25, height: 25)
                        .foregroundColor(.pink)
                }
                
            }
            ScrollView(.vertical,showsIndicators: false) {
                LazyVGrid(columns: gridItem,spacing: 10) {
                    ForEach(selectedImages, id: \.self) { image in
                        NavigationLink(destination:
                                        DetailClothingView(
                                            selectedImages: $imagesVModel.images,
                                            image: image)
                        ){
                            ItemView(image: image, height: 100)
                        }
                    }
                }
            }
        }
        .onAppear{
            if isEdit {
                selectedImages = imagesVModel.images
                isFavorite = itemsVModel.favorite
            }
        }
    }
    
    private func loadImages(from items: [PhotosPickerItem]) async {
        selectedImages.removeAll()
        for selection in items {
            if let data = try? await selection.loadTransferable(type: Data.self),
               let image = UIImage(data: data) {
                selectedImages.append(image)
            }
        }
    }
}


struct ItemView: View {
    let image: UIImage
    let height: CGFloat
    var body: some View {
        Image(uiImage: image)
            .resizable()
            .scaledToFit()
            .frame(height: height)
            .cornerRadius(10)
            .shadow(radius: 5)
    }
}
