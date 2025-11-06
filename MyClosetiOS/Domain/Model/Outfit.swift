//
//  Outfit.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

import SwiftUI
import SwiftData

@Model
class Outfit: Identifiable{
    @Attribute(.unique) var identifier: UUID
    var season: String
    var ocasion:String
    var note:String?
    var favourite:Bool
    var createAt: Date
    var images:[String]
    
    var clothes:[Clothing]
    
    init(identifier: UUID = UUID(), season: String, ocasion: String, note: String?, favourite: Bool, createAt: Date, images: [String], clothes: [Clothing]) {
        self.identifier = identifier
        self.season = season
        self.ocasion = ocasion
        self.note = note
        self.favourite = favourite
        self.createAt = createAt
        self.images = images
        self.clothes = clothes
    }
    
    var getNote:String {
        note ?? ""
    }
}
