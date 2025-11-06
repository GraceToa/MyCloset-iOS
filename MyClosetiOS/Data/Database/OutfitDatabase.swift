//
//  ManagerViewModel.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/11/24.
//

import SwiftUI
import SwiftData

protocol OutfitDatabaseProtocol {
    func insert(outfit: Outfit) throws
    func fetchAll() throws -> [Outfit]
    func update(identifier:UUID, season:String, ocassion:String, note:String?, favorite:Bool,pathsImages:[String]) throws
    func remove(identifier:UUID) throws
    func removeAllOutfits() throws
    func queryOutfit(option:String) throws -> [Outfit]
}

class OutfitDatabase:OutfitDatabaseProtocol {
    
    static let shared: OutfitDatabase = OutfitDatabase()
    
    @MainActor
    var container: ModelContainer = setupContainer(inMemory: false)
    
    private init(){}
    
    @MainActor
    static func setupContainer(inMemory:Bool) -> ModelContainer {
        do {
            let container = try ModelContainer(for: Outfit.self, configurations: ModelConfiguration(isStoredInMemoryOnly: inMemory))
            container.mainContext.autosaveEnabled = true
            return container
        }catch {
            print("Error \(error.localizedDescription)")
            fatalError("Database can't be created")
        }
    }
    
    @MainActor
    func insert(outfit: Outfit) throws {
        let clothes = createClothes(paths: outfit.images, outfitID: outfit.identifier)
        outfit.clothes = clothes
        
        container.mainContext.insert(outfit)
        
        do {
            try container.mainContext.save()
        }catch {
            print("Error \(error.localizedDescription)")
            throw ErrorDatabase.errorInsert
        }
    }
    
    @MainActor
    func fetchAll() throws -> [Outfit] {
        let fetchDescriptor = FetchDescriptor<Outfit>(sortBy: [SortDescriptor<Outfit>(\.createAt)])
        do {
            return try container.mainContext.fetch(fetchDescriptor)
        } catch {
            print("Error \(error.localizedDescription)")
            throw ErrorDatabase.errorFetch
        }
    }
    
    @MainActor
    func update(identifier:UUID, season:String, ocassion:String, note:String?, favorite:Bool,pathsImages:[String]) throws {
        let outfitPredicate = #Predicate<Outfit> {
            $0.identifier == identifier
        }
        
        var fetchDescriptor = FetchDescriptor<Outfit>(predicate: outfitPredicate)
        fetchDescriptor.fetchLimit = 1
        
        do {
            guard let updateOutfit = try container.mainContext.fetch(fetchDescriptor).first else { throw ErrorDatabase.errorUpdate }
            
            updateOutfit.season = season
            updateOutfit.ocasion = ocassion
            updateOutfit.note = note
            updateOutfit.favourite = favorite
            updateOutfit.images = pathsImages
            
            try container.mainContext.save()
        }catch {
            print("Error updating information")
            throw ErrorDatabase.errorUpdate
        }
    }
    

    @MainActor
    func remove(identifier:UUID) throws {
        let outfitPredicate = #Predicate<Outfit> {
            $0.identifier == identifier
        }
        
        var fetchDescriptor = FetchDescriptor<Outfit>(predicate: outfitPredicate)
        fetchDescriptor.fetchLimit = 1
        
        do {
            guard let deleteOutfit = try container.mainContext.fetch(fetchDescriptor).first else {
                throw ErrorDatabase.errorRemove }
            
            container.mainContext.delete(deleteOutfit)
            try container.mainContext.save()
        }catch {
            print("Error updating information")
            throw ErrorDatabase.errorRemove
        }
    }
    
    @MainActor
    func removeAllOutfits() throws {
        do {
            try container.mainContext.delete(model: Outfit.self)
        } catch {
            print("Failed to clear all Outfit data.")
            throw ErrorDatabase.errorRemoveAll
        }
    }
    
    @MainActor
    func getOutfit(identifier:UUID) throws -> Outfit {
        let outfitPredicate = #Predicate<Outfit> {
            $0.identifier == identifier
        }
        
        var fetchDescriptor = FetchDescriptor<Outfit>(predicate: outfitPredicate)
        fetchDescriptor.fetchLimit = 1
        
        do {
            guard let outfit = try container.mainContext.fetch(fetchDescriptor).first else { throw ErrorDatabase.errorRemove }
            return outfit
        }catch {
            print("Error can't get Outfit")
            throw ErrorDatabase.errorGet
        }
    }
    
    @MainActor
    func queryOutfit(option:String) throws -> [Outfit] {
        if let season = SeasonM.allCases.first(where: { $0.rawValue == option }) {
            do {
                let descriptor = FetchDescriptor<Outfit>(
                    predicate: #Predicate { $0.season == option.capitalized },
                    sortBy: [
                        .init(\.createAt)
                    ]
                )
                return try container.mainContext.fetch(descriptor)
             } catch {
                 print("Fetch failed")
                 throw ErrorDatabase.errorSearch
             }
          }
        if let season = OcassionM.allCases.first(where: { $0.rawValue == option }) {
            do {
                let descriptor = FetchDescriptor<Outfit>(
                    predicate: #Predicate { $0.ocasion == option.capitalized },
                    sortBy: [
                        .init(\.createAt)
                    ]
                )
                return try container.mainContext.fetch(descriptor)
             } catch {
                 print("Fetch failed")
                 throw ErrorDatabase.errorSearch
             }
          }
        throw ErrorDatabase.errorSearch
    }
    
    @MainActor
    func querySeason(option:String) throws -> [Outfit] {
        do {
            let descriptor = FetchDescriptor<Outfit>(
                predicate: #Predicate { $0.season == option.capitalized },
                sortBy: [
                    .init(\.createAt)
                ]
            )
            return try container.mainContext.fetch(descriptor)
         } catch {
             print("Fetch failed")
             throw ErrorDatabase.errorSearch
         }
    }
    
    @MainActor
    func queryOcassion(option:String) throws -> [Outfit] {
        do {
            let descriptor = FetchDescriptor<Outfit>(
                predicate: #Predicate { $0.ocasion == option.capitalized },
                sortBy: [
                    .init(\.createAt)
                ]
            )
            return try container.mainContext.fetch(descriptor)
         } catch {
             print("Fetch failed")
             throw ErrorDatabase.errorSearch
         }
    }
    
    @MainActor
    func queryFavorite(option:Bool) throws -> [Outfit] {
        do {
            let descriptor = FetchDescriptor<Outfit>(
                predicate: #Predicate { $0.favourite == option },
                sortBy: [
                    .init(\.createAt)
                ]
            )
            return try container.mainContext.fetch(descriptor)
         } catch {
             print("Fetch failed")
             throw ErrorDatabase.errorSearch
         }
    }
    
    func createClothes(paths:[String],outfitID:UUID ) -> [Clothing] {
        var clothes:[Clothing] = []
        var outfitsID:[UUID] = []
        for p in paths {
            outfitsID.append(outfitID)
            let clothe = saveClothesDefault(path: p, outfitsID: outfitsID)
            clothes.append(clothe)
        }
        return clothes
    }
    
    func saveClothesDefault(path:String,outfitsID:[UUID]) -> Clothing {
        return Clothing(id: UUID(), path: path, color: ColorMC.brown.rawValue, favourite: false, createDate: Date(), outfitID: outfitsID)
    }
}
