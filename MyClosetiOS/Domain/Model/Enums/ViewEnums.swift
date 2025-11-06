//
//  ViewEnums.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 19/12/24.
//

import SwiftUI

enum SeasonM: String,CaseIterable, Identifiable {
    case summer = "Summer"
    case Autum = "Autum"
    case Winter = "Winter"
    case Springn = "Spring"
    
    var id: String { rawValue }
}

enum DropdownOutfit: CaseIterable {
    case season
    case ocassion
    case note
    case favourite
}

enum OcassionM: String, CaseIterable {
    case casual = "Casual"
    case polity = "Formal"
    case party = "Party"
    case sports = "Sport"
    case work = "Work"
    case other = "Other"
}

enum ColorMC: String, CaseIterable {
    case black = "Black"
    case white = "White"
    case blue = "Blue"
    case yellow = "Yellow"
    case red = "Red"
    case green = "Green"
    case gray = "Gray"
    case brown = "Brown"
    case pink = "Pink"
}
