//
//  GetOutfitUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//
import Foundation

//protocol GetOutfitProtocol {
//    func getOutfit(identifier:UUID) throws -> Outfit
//}

struct GetOutfitUseCase {
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
//    func getOutfit(identifier:UUID) throws -> Outfit {
//        try outfitDatabase.getOutfit(identifier: identifier)
//    }
}
