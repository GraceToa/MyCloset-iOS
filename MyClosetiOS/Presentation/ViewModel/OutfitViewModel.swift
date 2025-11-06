//
//  OutfitViewModel.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/11/24.
//

import SwiftUI
import CommonCrypto

class OutfitViewModel: ObservableObject {
    
    @Published var outfits: [Outfit]
    var databaseError: ErrorDatabase?
    
    var createOutfitUseCase: CreateOutfitProtocol
    var fetchAllOutfitUseCase:FetchAllOutfitProtocol
    var updateOutfitUseCase: UpdateOutfitProtocol
    var removeOutfitUseCase: RemoveOutfitProtocol
    var removeOutfitAllUseCase: RemoveOutfitAllProtocol
    var queryOutfitUseCase: QueryOutfitUseCaseProtocol
    
    init(outfits:[Outfit] = [],
         createOutfitUseCase:CreateOutfitProtocol = CreateOutfitUseCase(),
         fetchAllOutfitUseCase:FetchAllOutfitProtocol = FetchAllOutfitUseCase(),
         updateOutfitUseCase:UpdateOutfitProtocol = UpdateOutfitUseCase(),
         removeOutfitUseCase:RemoveOutfitProtocol = RemoveOutfitUseCase(),
         removeOutfitAllUseCase:RemoveOutfitAllProtocol = RemoveOutfitAllUseCase(),
         queryOutfitUseCase:QueryOutfitUseCaseProtocol = QueryOutfitUseCase()
    ) {
        self.outfits = outfits
        self.createOutfitUseCase = createOutfitUseCase
        self.fetchAllOutfitUseCase = fetchAllOutfitUseCase
        self.updateOutfitUseCase = updateOutfitUseCase
        self.removeOutfitUseCase = removeOutfitUseCase
        self.removeOutfitAllUseCase = removeOutfitAllUseCase
        self.queryOutfitUseCase = queryOutfitUseCase
        fetchAllOutfits()
    }
    
    func createOutfitWith(season:String,ocassion:String,note:String,favourite:Bool,images:[String],clothes:[Clothing]){
        do {
            try createOutfitUseCase.createOutfitWith(season: season, ocassion: ocassion, note: note, favourite: favourite, images: images, clothes: clothes)
            fetchAllOutfits()
        }catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    func fetchAllOutfits() {
        do {
            outfits = try fetchAllOutfitUseCase.fetchAll()
        }catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    func updateOutfitWith(identifier: UUID, season:String, ocassion:String, note:String?, favorite:Bool,pathsImages:[String]) {
        do {
            try updateOutfitUseCase.updateOutfitWith(identifier: identifier, season: season, ocassion: ocassion, note: note, favorite: favorite, pathsImages: pathsImages)
        }catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    func removeOutfitWith(identifier:UUID) {
        do {
            try removeOutfitUseCase.removeOutfitWith(identifier: identifier)
            fetchAllOutfits()
        }catch let error as ErrorDatabase{
            print("Error \(error.localizedDescription)")
            databaseError = error
        }catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    func removeOutfitAll() {
        do {
            try removeOutfitAllUseCase.removeOutfitAll()
            fetchAllOutfits()
        }catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    func queryOutfitWith(option:String) -> [Outfit] {
        do {
            return try queryOutfitUseCase.query(option: option)
        }catch let error as ErrorDatabase{
            print("Error \(error.localizedDescription)")
            databaseError = error
        }catch {
            print("Error \(error.localizedDescription)")
        }
        return []
    }
}


