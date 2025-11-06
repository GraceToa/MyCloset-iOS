//
//  SearchListView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/11/24.
//

import SwiftUI
import SwiftData

struct SearchListView: View {
    
    var outfitViewModel: OutfitViewModel
    @ObservedObject var imagesVModel: ImageViewModel
    @ObservedObject var itemsVModel: OutifitItemsViewModel
    @State private var searchText = ""
    @State private var showAlert = false
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack (spacing: -20) {
            VStack {
                Text("Mis Outfits ")
                    .customTextModifier(
                        font: .custom(Constants.fontTitle, size: 46),
                        colorT: .textTitle,
                        aligment: .center
                    )
            }
            HStack {
                TextField("Search...", text: $searchText)
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.blue)
            }
        }
        .padding(
            EdgeInsets(
                top: 20,
                leading: 15,
                bottom: 20,
                trailing: 15)
        )
        .navigationBarItems(trailing: Button(action: {
            showAlert.toggle() }) {
                Image(systemName: "trash")
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Alert"),
                    message: Text("Are you sure you want to delete?"),
                    primaryButton: .default(Text("Accept")) {
                        outfitViewModel.removeOutfitAll()
                        presentationMode.wrappedValue.dismiss()
                    },secondaryButton: .cancel(Text("Cancel")) {
                        print("Cancelar pulsado")
                    }
                )
            })
        if searchText == "" {
            OutfitListDefault(
                outfitViewModel: outfitViewModel,
                imagesVModel:imagesVModel,
                itemsVModel: itemsVModel
            )
        }else {
            OutfitSearch(
                outfitViewModel: outfitViewModel,
                imagesVModel:imagesVModel,
                itemsVModel: itemsVModel,
                searchText: $searchText
            )
        }
    }
}

struct OutfitListDefault: View {
    var outfitViewModel: OutfitViewModel
    @ObservedObject var imagesVModel: ImageViewModel
    @ObservedObject var itemsVModel: OutifitItemsViewModel
    
    var body: some View {
        Form {
            
            ForEach(SeasonM.allCases) { season in
                let outfits = outfitViewModel.outfits
                if outfits.count > 0 {
                    let outfitsQuery = outfitViewModel.queryOutfitWith(option: season.rawValue)
                    if outfitsQuery.count > 0 {
                        Section(header: (Text(season.rawValue).foregroundColor(.textTitle))) {
                            ForEach(outfitsQuery) { outfit in
                                NavigationLink(
                                    destination: DetailOutfitView(
                                        outfitViewModel: outfitViewModel,
                                        imagesVModel:imagesVModel,
                                        itemsVModel: itemsVModel,
                                        outfit: outfit)
                                ){
                                        VStack (alignment: .leading, spacing: -10) {
                                            HStack{
                                                Label(
                                                    outfit.ocasion,
                                                    systemImage: outfit.favourite ? "heart.fill" : "heart"
                                                ).customLabelModifier(
                                                    font:.title3,
                                                    textColor:.gray,
                                                    iconColor:.pink,
                                                    fontSize: 24
                                                )
                                            }
                                            Text(outfit.getNote)
                                                .customTextModifier(
                                                    font:.footnote,
                                                    colorT: .gray,
                                                    aligment: .leading
                                                )
                                        }
                                    }
                            }
                        }
                    }
                }
            }
        }
        .cornerRadius(20)
        .padding(EdgeInsets(top: 0, leading: 15, bottom: 0, trailing: 15))
    }
}

struct OutfitSearch :View {
    var outfitViewModel: OutfitViewModel
    @ObservedObject var imagesVModel: ImageViewModel
    @ObservedObject var itemsVModel: OutifitItemsViewModel

    @Binding  var searchText:String
    
    let season = SeasonM.allCases.map { $0.rawValue }
    let ocassion = OcassionM.allCases.map { $0.rawValue }
    let colors = ColorMC.allCases.map {$0.rawValue}
    let favoriteYes = Constants.favoriteYes
    let favoriteNo = Constants.favoriteNO
    
    var body: some View {
        Form {
            if season.contains(searchText.capitalized) {
                Section(header: (Text(searchText).foregroundColor(.textTitle))){
                    ForEach(outfitViewModel.queryOutfitWith(option:searchText)){ outfit in
                        NavigationLink(
                            destination: DetailOutfitView(
                                outfitViewModel: outfitViewModel,
                                imagesVModel:imagesVModel,
                                itemsVModel: itemsVModel,
                                outfit: outfit)){
                                HStack{
                                    Label(
                                        outfit.ocasion,
                                        systemImage: outfit.favourite ? "heart.fill" : "heart")
                                    .customLabelModifier(
                                        font:.title3,
                                        textColor:.gray
                                        , iconColor:.pink,
                                        fontSize: 24
                                    )
                                }
                            }
                    }
                }
            }
            
            else if ocassion.contains(searchText.capitalized){
                Section(header: (Text(searchText).foregroundColor(.textTitle))){
                    ForEach(outfitViewModel.queryOutfitWith(option:searchText)){ outfit in
                        NavigationLink(
                            destination: DetailOutfitView(
                                outfitViewModel: outfitViewModel,
                                imagesVModel:imagesVModel,
                                itemsVModel: itemsVModel,
                                outfit: outfit)){
                                HStack{
                                    Label(
                                        outfit.season,
                                        systemImage: outfit.favourite ? "heart.fill" : "heart")
                                    .customLabelModifier(
                                        font:.title3,
                                        textColor:.gray,
                                        iconColor:.pink,
                                        fontSize: 24
                                    )
                                }
                            }
                    }
                }
            }
//            else if Constants.favoriteYes.contains(searchText.capitalized){
//                Section(header: (Text(searchText).foregroundColor(.textTitle))){
//                    ForEach(outfitViewModel.queryOutfitWith(option:true)){ item in
//                        NavigationLink(
//                            destination: DetailOutfitView(outfit:item)){
//                                HStack{
//                                    Label(item.ocasion,systemImage: item.favourite ? "heart.fill" : "heart").customLabelModifier(font:.title3, textColor:.gray , iconColor:.pink , fontSize: 24)
//                                }
//                            }
//                    }
//                }
//            }else if Constants.favoriteNO.contains(searchText.capitalized){
//                Section(header: (Text(searchText).foregroundColor(.textTitle))){
//                    ForEach(outfitViewModel.queryOutfitWith(option:false)){ item in
//                        NavigationLink(
//                            destination: DetailOutfitView(outfit:item)){
//                                HStack{
//                                    Label(item.ocasion,systemImage: item.favourite ? "heart.fill" : "heart").customLabelModifier(font:.title3, textColor:.gray , iconColor:.pink , fontSize: 24)
//                                }
//                            }
//                    }
//                }
//            }
//            else if colors.contains(searchText.capitalized){
//                Section(header: (Text(searchText).foregroundColor(.textTitle))){
//                    ForEach(outfitViewModel.queryOutfitWith(option:searchText)){ item in
//                        NavigationLink(
//                            destination: DetailOutfitView(outfit:item)){
//                                HStack{
//                                    Label(item.ocasion,systemImage: item.favourite ? "heart.fill" : "heart").customLabelModifier(font:.title3, textColor:.gray , iconColor:.pink , fontSize: 24)
//                                }
//                            }
//                    }
//                }
//            }
            else {
                Text("Outfit no find, You want to create it ").customTextModifier(font: .title2, colorT: .textTitle, aligment: .leading)
            }
            
        }
        .cornerRadius(20)
        .padding(EdgeInsets(top: 0, leading: 15, bottom: 0, trailing: 15))
    }
}

