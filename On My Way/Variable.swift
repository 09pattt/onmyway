//
//  Constants.swift
//  On My Way
//
//  Created by พัดพัด on 14/12/26.
//

import Foundation

var username: String = "09pattt"

func greeting_on_time() -> String {
    let hour = Calendar.current.component(.hour, from: Date())
    
    switch hour {
    case 4..<12:
        return "Good morning"
    case 12..<18:
        return "Good afternoon"
    case 18..<24:
        return "Good evening"
    default:
        return "Hello, mate."
    }
}
