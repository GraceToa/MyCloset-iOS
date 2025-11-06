//
//  FileManagerViewModel.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 20/11/24.
//

import SwiftUI
import CommonCrypto

class OutfitFileManager {
    
    func saveImageInDirectory(image: UIImage) throws -> String? {
        
        guard let directory = retrieveURLFromUserDefaults() else {return nil}
        guard let imageHash = hashForImage(image) else {return nil}
        
        let url = directory.appendingPathComponent("\(imageHash).jpg")

        if FileManager.default.fileExists(atPath: url.path){
            return url.path()
        }
        
        guard let data = image.jpegData(compressionQuality: 0.8) else { return nil }
        
        do {
            try data.write(to: url)
            return url.path
        } catch {
            throw error
        }
    }
    
    func createDirectoryImages() -> (isCreateDir:Bool, url:URL?) {
       
        let fileManager = FileManager.default
        let urls = fileManager.urls(for: .documentDirectory, in: .userDomainMask)

        if existKeyInUserDefaultsForDirImages() {
            if  let  directory = retrieveURLFromUserDefaults() {
                if fileManager.fileExists(atPath: directory.path) {
                    return (true,directory)
                }else {
                    do {
                        try fileManager.createDirectory(at: directory, withIntermediateDirectories: true, attributes: nil)
                        return (true,directory)
                    } catch {
                        print("Error creating directory from UserDefaults: \(error.localizedDescription)")
                        return (false,nil)
                    }
                }
            }
        }
        
        if let documentsDirectory = urls.first {
               let newDirectoryURL = documentsDirectory.appendingPathComponent("MyCloset")
               do {
                   try fileManager.createDirectory(at: newDirectoryURL, withIntermediateDirectories: true, attributes: nil)
                   saveURLInUserDefaults(newDirectoryURL)
                   return (true, newDirectoryURL)
               } catch {
                   print("Error creating directory in Documents: \(error.localizedDescription)")
                   return (false, nil)
               }
           }
        return (false,nil)
    }
    
    func existKeyInUserDefaultsForDirImages() -> Bool {
        return (UserDefaults.standard.string(forKey: "imagesDirPath") != nil)
    }
    
    func saveURLInUserDefaults(_ url: URL) {
        let urlString = url.path
        UserDefaults.standard.set(urlString, forKey: "imagesDirPath")
        UserDefaults.standard.synchronize()
    }
    
    func retrieveURLFromUserDefaults() -> URL? {
        if let urlString = UserDefaults.standard.string(forKey: "imagesDirPath"){
            return URL(fileURLWithPath: urlString)
        }
        return nil
    }

    private func hashForImage(_ image: UIImage) -> String? {
        guard let data = image.pngData() else { return nil }
        var hash = [UInt8](repeating: 0, count: Int(CC_SHA256_DIGEST_LENGTH))
        data.withUnsafeBytes {
            _ = CC_SHA256($0.baseAddress, CC_LONG(data.count), &hash)
        }
        return hash.map { String(format: "%02hhx", $0) }.joined()
    }
    
    func loadImageFromDirectory(fileImage: String) -> UIImage? {
        let fileManager = FileManager.default
        let nameImage =  fileImage.split(separator: "/")

        do {
            if  let  directory = retrieveURLFromUserDefaults() {
                let directoryContents = try fileManager.contentsOfDirectory(atPath: directory.path)
                if (directoryContents.first(where: { $0 == nameImage[nameImage.count - 1] }) != nil) {
                    return UIImage(contentsOfFile: fileImage)
                }
            }
        } catch { print("Error al listar el contenido del directorio: \(error)") }
        return nil
    }
}
