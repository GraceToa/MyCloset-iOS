//
//  FetchAllOutfitUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

protocol FetchAllOutfitProtocol {
    func fetchAll() throws -> [Outfit]
}

struct FetchAllOutfitUseCase: FetchAllOutfitProtocol {
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
    func fetchAll() throws -> [Outfit] {
        try outfitDatabase.fetchAll()
    }
}
