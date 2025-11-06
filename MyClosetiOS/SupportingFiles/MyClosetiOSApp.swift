//
//  MyClosetiOSApp.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/11/24.
//

import SwiftUI
import Firebase


class AppDelegate: NSObject, UIApplicationDelegate {
    
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}

@main
struct MyClosetiOSApp: App {
    //Register app delegate for Firebase setup
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate    
    
    var body: some Scene {
        WindowGroup {            
            RootView()
        }
    }
}
