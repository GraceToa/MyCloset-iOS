//
//  UpdateOutfitUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

import Foundation

protocol UpdateOutfitProtocol {
    func updateOutfitWith(identifier: UUID, season:String, ocassion:String, note:String?, favorite:Bool,pathsImages:[String]) throws
}

struct UpdateOutfitUseCase: UpdateOutfitProtocol {
    
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
    func updateOutfitWith(identifier: UUID, season:String, ocassion:String, note:String?, favorite:Bool,pathsImages:[String]) throws {
        try outfitDatabase.update(identifier: identifier, season: season, ocassion: ocassion, note: note, favorite: favorite, pathsImages: pathsImages)
    }
}
