//
//  RemoveOutfitUseCase.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//
import Foundation

protocol RemoveOutfitProtocol {
    func removeOutfitWith(identifier:UUID) throws
}

struct RemoveOutfitUseCase:RemoveOutfitProtocol {
    var outfitDatabase: OutfitDatabaseProtocol
    
    init(outfitDatabase: OutfitDatabaseProtocol = OutfitDatabase.shared) {
        self.outfitDatabase = outfitDatabase
    }
    
    func removeOutfitWith(identifier:UUID) throws {
        try outfitDatabase.remove(identifier: identifier)
    }
}
