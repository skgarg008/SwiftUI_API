//
//  Comment.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//
import Foundation

struct Comment: Codable {
    let id: Int
    var name: String?
    
    enum CodingKeys: CodingKey {
        case id
        case name
    }
}
