//
//  OutfitViewModelIntegrationTests.swift
//  MyClosetiOSUITests
//
//  Created by Grace Toa on 20/12/24.
//

import XCTest
@testable import MyClosetiOS

@MainActor
final class OutfitViewModelIntegrationTests: XCTestCase {
    
    var sut: OutfitViewModel!

    override func setUpWithError() throws {
        let database =  OutfitDatabase.shared
        database.container = OutfitDatabase.setupContainer(inMemory: true)
        
        let createOutfitUseCase = CreateOutfitUseCase(outfitDatabase: database)
        let fetchAllOutfitNoteUseCase = FetchAllOutfitUseCase(outfitDatabase: database)
        
        sut = OutfitViewModel(createOutfitUseCase: createOutfitUseCase,fetchAllOutfitUseCase: fetchAllOutfitNoteUseCase)
        
    }

    override func tearDownWithError() throws {
    }

    func testCreateOutfit() {
        
        let images = ["library/shirt","library/dresser","library/shoes"]
        //Given
        sut.createOutfitWith(season: "Winter", ocassion: "Work", note: "For Monday", favourite: true, images: images, clothes: [])
        
        //When
        let outfit = sut.outfits.first
        
        //Then
        XCTAssertNotNil(outfit)
        XCTAssertEqual(outfit?.season, "Winter")
        XCTAssertEqual(sut.outfits.count, 1,"Debería haber solo 1 outfit")
    }
    
    func testCreateTwoOutfit() {
        let season1 = "Winter"
        let ocasion1 = "formal"
        let note1 = "This is for work"
        let favorite1 = true
        let images1 = ["library/shirt","library/dresser","library/shoes"]
        
        let season2 = "Spring"
        let ocasion2 = "Party"
        let note2 = "for my birthday"
        let favorite2 = false
        let images2 = ["library/shirt","library/dresser","library/shoes"]
        
        sut.createOutfitWith(season: season1, ocassion: ocasion1, note: note1, favourite: favorite1, images: images1, clothes: [])
        sut.createOutfitWith(season: season2, ocassion: ocasion2, note: note2, favourite: favorite2, images: images2, clothes: [])
        
        let firstOutfit = sut.outfits.first
        let lastOutfit = sut.outfits.last
        
        XCTAssertNotNil(firstOutfit)
        XCTAssertEqual(firstOutfit?.season, season1)
        XCTAssertEqual(firstOutfit?.ocasion, ocasion1)
        XCTAssertEqual(firstOutfit?.note, note1)
        XCTAssertEqual(firstOutfit?.favourite, favorite1)
        XCTAssertNotNil(lastOutfit)
        XCTAssertEqual(lastOutfit?.season, season2)
        XCTAssertEqual(lastOutfit?.ocasion, ocasion2)
        XCTAssertEqual(lastOutfit?.note, note2)
        XCTAssertEqual(lastOutfit?.favourite, favorite2)
    }

    func testUpdateOutfit() {
        let season1 = "Winter"
        let ocasion1 = "formal"
        let note1 = "This is for work"
        let favorite1 = true
        let images1 = ["library/shirt","library/dresser","library/shoes"]
        sut.createOutfitWith(season: season1, ocassion: ocasion1, note: note1, favourite: favorite1, images: images1, clothes: [])
        
        let newSeason = "Spring"
        let newOcasion = "party"
        let newNote = ""
        let newFavorite = false
        
        if let id = sut.outfits.first?.identifier {
            sut.updateOutfitWith(identifier: id, season: newSeason, ocassion: newOcasion, note: newNote, favorite: newFavorite, pathsImages: images1)
            sut.fetchAllOutfits()
            
            XCTAssertEqual(sut.outfits.count, 1, "There should be one outfit")
            XCTAssertEqual(sut.outfits.first?.season, newSeason)
            XCTAssertEqual(sut.outfits.first?.ocasion, newOcasion)
            XCTAssertEqual(sut.outfits.first?.getNote, newNote)
            XCTAssertEqual(sut.outfits.first?.favourite, newFavorite)

        }else {
            XCTFail("Outfit not create")
        }
    }
    
    func testRemoveOutfit() {
        let images = ["library/shirt","library/dresser","library/shoes"]

        sut.createOutfitWith(season: "Winter", ocassion: "casual", note: "", favourite: true, images: images, clothes: [])
        sut.createOutfitWith(season: "Summer", ocassion: "party", note: "for to go club", favourite: true, images: images, clothes: [])
        
        guard let outfit = sut.outfits.last else {
            XCTFail("Outfit not create")
            return
        }
        
        sut.removeOutfitWith(identifier: outfit.identifier)
        
        XCTAssertEqual(sut.outfits.count, 1,"There should be one outfit into database")
        XCTAssertNil(sut.databaseError)
       
    }

}
