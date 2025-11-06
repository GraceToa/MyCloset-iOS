//
//  User.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/1/25.
//

import Foundation

struct User {
    let id:UUID
    let email:String
    let name:String
    
    init(id: UUID = UUID(), email: String, name:String) {
        self.id = id
        self.email = email
        self.name = name
    }
  
}
