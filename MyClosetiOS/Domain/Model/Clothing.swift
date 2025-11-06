//
//  Clothing.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

import SwiftUI
import SwiftData

@Model
class Clothing: Identifiable {
    @Attribute(.unique) var id: UUID
    var path:String
    var color:String
    var favourite:Bool
    var createDate: Date
    var outfitID: [UUID]
    
    init(id: UUID, path: String, color: String, favourite: Bool, createDate: Date, outfitID: [UUID]) {
        self.id = id
        self.path = path
        self.color = color
        self.favourite = favourite
        self.createDate = createDate
        self.outfitID = outfitID
    }
}
