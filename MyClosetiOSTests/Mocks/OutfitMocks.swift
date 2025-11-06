//
//  OutfitMocks.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 9/1/25.
//

import Foundation
@testable import MyClosetiOS

var mockDatabase: [Outfit] = []

struct CreateOutfitUseCaseMock: CreateOutfitProtocol {
    func createOutfitWith(season: String, ocassion: String, note: String, favourite: Bool, images: [String], clothes: [MyClosetiOS.Clothing]) throws {
        let outfit = Outfit(season: season, ocasion: ocassion, note: note, favourite: favourite, createAt:.now, images:images, clothes: [])
        mockDatabase.append(outfit)
    }
}

struct FetchAllOutfitUseCaseMock:FetchAllOutfitProtocol {
    func fetchAll() throws -> [MyClosetiOS.Outfit] {
        return mockDatabase
    }
}

struct UpdateOutfitUseCaseMock:UpdateOutfitProtocol {
    func updateOutfitWith(identifier: UUID, season: String, ocassion: String, note: String?, favorite: Bool, pathsImages: [String]) throws {
        if let index = mockDatabase.firstIndex(where: { $0.identifier == identifier }) {
            mockDatabase[index].season = season
            mockDatabase[index].ocasion = ocassion
            mockDatabase[index].note = note
            mockDatabase[index].favourite = favorite
            mockDatabase[index].images = pathsImages
        }
    }
}

struct RemoveOutfitUseCaseMock:RemoveOutfitProtocol {
    func removeOutfitWith(identifier: UUID) throws {
        if let index = mockDatabase.firstIndex(where: { $0.identifier == identifier }) {
            mockDatabase.remove(at: index)
        }
    }
}

struct RemoveAllOutfitUseCaseMock:RemoveOutfitAllProtocol {
    func removeOutfitAll() throws {
        mockDatabase.removeAll()
    }
}

struct QueryOutfitUseCaseMock:QueryOutfitUseCaseProtocol {
    func query(option: String) throws -> [MyClosetiOS.Outfit] {
        return mockDatabase
    }
}
