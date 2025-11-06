//
//  CreateOutfitUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

import Foundation

protocol CreateOutfitProtocol {
    func createOutfitWith(season:String,ocassion:String,note:String,favourite:Bool,images:[String],clothes:[Clothing]) throws
}

struct CreateOutfitUseCase: CreateOutfitProtocol {
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
    func createOutfitWith(season:String,ocassion:String,note:String,favourite:Bool,images:[String],clothes:[Clothing]) throws {
        let outfit:Outfit = .init(season: season, ocasion: ocassion, note: note, favourite: favourite, createAt: .now, images: images, clothes: clothes)
        try outfitDatabase.insert(outfit: outfit)
    }
}
