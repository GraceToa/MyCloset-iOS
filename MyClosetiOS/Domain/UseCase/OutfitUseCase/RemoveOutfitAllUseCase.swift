//
//  RemoveOutfitAllUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

protocol RemoveOutfitAllProtocol {
    func removeOutfitAll() throws
}

struct RemoveOutfitAllUseCase:RemoveOutfitAllProtocol {
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
    func removeOutfitAll() throws {
        try outfitDatabase.removeAllOutfits()
    }
}
