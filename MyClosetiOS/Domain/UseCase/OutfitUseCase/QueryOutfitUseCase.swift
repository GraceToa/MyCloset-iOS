//
//  QueryOutfitUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/1/25.
//

protocol QueryOutfitUseCaseProtocol {
    func query(option:String) throws -> [Outfit]
}

struct QueryOutfitUseCase: QueryOutfitUseCaseProtocol {
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
    func query(option:String) throws -> [Outfit] {
        try outfitDatabase.queryOutfit(option:option )
    }
}
