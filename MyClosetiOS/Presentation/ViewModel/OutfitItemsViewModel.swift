//
//  OutifiItemsViewModel.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/1/25.
//

import SwiftUI

class OutifitItemsViewModel: ObservableObject {
    @Published var season:String = ""
    @Published var ocassion:String = ""
    @Published var note:String = ""
    @Published var favorite:Bool = false
    @Published var isOutfitCreate: Bool = false

}
