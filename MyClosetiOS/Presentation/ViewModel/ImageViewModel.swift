//
//  ImageViewModel.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/1/25.
//

import SwiftUI
import Combine

class ImageViewModel: ObservableObject {

    @Published var images:[UIImage] = []
    @Published var isEmptyImages: Bool = false
    private var cancellables = Set<AnyCancellable>()
    
    private var fileManager = OutfitFileManager()

    //    @Published var imagePath:[String:UIImage] = [:]

    init() {
        self.images = images
        $images
            .map { self.isImagesEmpty($0) }
            .assign(to: \.isEmptyImages, on: self)
            .store(in: &cancellables)
    }
    
    private func isImagesEmpty(_ images: [UIImage]) -> Bool {
        return images.count > 0
    }
    
    func getImagesFromDir(paths:[String]) -> [UIImage] {
        var images:[UIImage] = []
        for i in paths {
            let img = fileManager.loadImageFromDirectory(fileImage: i) ?? UIImage()
            images.append(img)

        }
        return images
    }
        
    func saveAndGetImages() throws -> [String] {
        var paths:[String] = []
        for i in images {
            do {
                guard let path = try fileManager.saveImageInDirectory(image: i) else { return [] }
                paths.append(path )
            }catch {
                throw error
            }
        }
        return paths
    }

//    private func getImagesValue() {
//        images.removeAll()
//        for i in imagePath {
//            images.append(i.value)
//        }
//    }
//
//    func getPathImage(image:UIImage) -> String {
//        for dic in imagePath {
//            if dic.value == image {
//                return dic.key
//            }
//        }
//        return ""
//    }

}
