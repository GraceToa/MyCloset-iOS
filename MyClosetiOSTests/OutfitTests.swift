//
//  OutfitTests.swift
//  MyClosetiOSTests
//
//  Created by Grace Toa on 2/1/25.
//

import XCTest
@testable import MyClosetiOS

final class OutfitTests: XCTestCase {

    func testOutfitInitialization() {
        
        let season = "Winter"
        let ocasion = "formal"
        let note = "This is for work"
        let favorite = true
        let date = Date()
        let images = ["library/shirt","library/dresser","library/shoes"]
        
        let outfit = Outfit(season: season, ocasion: ocasion, note: note, favourite: favorite, createAt:date, images:images, clothes: [])
        
        XCTAssertEqual(outfit.season, season, "Season shoudl be equal to Test season")
        XCTAssertEqual(outfit.ocasion, ocasion, "Ocasion shoudl be equal to Test ocasion")
        XCTAssertEqual(outfit.createAt, date)
    }
    
    func testOutfitNoteEmptyText(){
        let season = "Winter"
        let ocasion = "formal"
        let favorite = true
        let date = Date()
        let images = ["library/shirt","library/dresser","library/shoes"]
        
        let outfit = Outfit(season: season, ocasion: ocasion, note: nil, favourite: favorite, createAt:date, images:images, clothes: [])
        
        XCTAssertEqual(outfit.getNote, "")
        
    }
 
}
