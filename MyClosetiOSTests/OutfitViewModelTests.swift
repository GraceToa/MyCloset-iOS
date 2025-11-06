//
//  OutfitViewModelTests.swift
//  MyClosetiOSUITests
//
//  Created by Grace Toa on 19/12/24.
//

import XCTest
@testable import MyClosetiOS

final class OutfitViewModelTests: XCTestCase {
    
 /*
    OUTFITVIEWMODEL --> USECASE MOCK
  */
    
    var outfitViewModel: OutfitViewModel!
    
    override func setUpWithError() throws {
        outfitViewModel = OutfitViewModel(
            createOutfitUseCase: CreateOutfitUseCaseMock(),
            fetchAllOutfitUseCase: FetchAllOutfitUseCaseMock(),
            updateOutfitUseCase: UpdateOutfitUseCaseMock(),
            removeOutfitUseCase: RemoveOutfitUseCaseMock(),
            removeOutfitAllUseCase: RemoveAllOutfitUseCaseMock(),
            queryOutfitUseCase: QueryOutfitUseCaseMock()
        )
    }
    
    override func tearDownWithError() throws {
        mockDatabase = []
    }
    
    func testCreateOutfit() {
        let season = "Autumn"
        let ocasion = "formal"
        let note = "This is for dinner"
        let favorite = true
        let images = ["library/shirt","library/dresser","library/shoes"]
        
        outfitViewModel.createOutfitWith(season: season, ocassion: ocasion, note: note, favourite: favorite, images: images, clothes: [])
        
        XCTAssertEqual(outfitViewModel.outfits.count, 1)
        XCTAssertEqual(outfitViewModel.outfits.first?.season, season)
        XCTAssertEqual(outfitViewModel.outfits.first?.getNote, note)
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
        
        outfitViewModel.createOutfitWith(season: season1, ocassion: ocasion1, note: note1, favourite: favorite1, images: images1, clothes: [])
        outfitViewModel.createOutfitWith(season: season2, ocassion: ocasion2, note: note2, favourite: favorite2, images: images2, clothes: [])
        
        XCTAssertEqual(outfitViewModel.outfits.count, 2)
        XCTAssertEqual(outfitViewModel.outfits[0].season, season1)
        XCTAssertEqual(outfitViewModel.outfits[0].getNote, note1)
        
        XCTAssertEqual(outfitViewModel.outfits[1].season, season2)
        XCTAssertEqual(outfitViewModel.outfits[1].getNote, note2)
        
    }
    
    func testUpdateOutfit() {
        let season = "Spring"
        let ocasion = "Party"
        let note = "for my birthday"
        let favorite = false
        let images = ["library/shirt","library/dresser","library/shoes"]
        
        outfitViewModel.createOutfitWith(season: season, ocassion: ocasion, note: note, favourite: favorite, images: images, clothes: [])
        
        let newOcasion = "Summer"
        let newNote = ""
        let newFavorite = true
        
        if let id = outfitViewModel.outfits.first?.identifier {
            outfitViewModel.updateOutfitWith(identifier: id, season: season, ocassion: newOcasion, note: newNote, favorite: newFavorite, pathsImages: images)
            
            XCTAssertEqual(outfitViewModel.outfits.first?.ocasion, newOcasion)
            XCTAssertEqual(outfitViewModel.outfits.first?.note, newNote)
            XCTAssertEqual(outfitViewModel.outfits.first?.favourite, newFavorite)
            XCTAssertEqual(outfitViewModel.outfits.first?.season, season)

        }else {
            XCTFail("No outfit was created")
        }
    }
    
    func testRemoveOutfit()  {
        let season = "Spring"
        let ocasion = "Party"
        let note = "for my birthday"
        let favorite = false
        let images = ["library/shirt","library/dresser","library/shoes"]
        
        outfitViewModel.createOutfitWith(season: season, ocassion: ocasion, note: note, favourite: favorite, images: images, clothes: [])
        
        if let id = outfitViewModel.outfits.first?.identifier {
            outfitViewModel.removeOutfitWith(identifier: id)
            
            XCTAssertTrue(outfitViewModel.outfits.isEmpty)
        }else {
            XCTFail("No outfit was created")
        }
    }
    
    func testQueryOutfit() {
        let season = "Autumn"
        let ocasion = "formal"
        let note = "This is for dinner"
        let favorite = true
        let images = ["library/shirt","library/dresser","library/shoes"]
        
        outfitViewModel.createOutfitWith(season: season, ocassion: ocasion, note: note, favourite: favorite, images: images, clothes: [])
        
        let option = "Autumn"
        let outfits = outfitViewModel.queryOutfitWith(option: option)
        
        
        if let outfit = outfitViewModel.outfits.first {
            XCTAssertEqual(outfit.season, outfits[0].season)
        }else {
            XCTFail("No found outfit ")
        }
    }
}
