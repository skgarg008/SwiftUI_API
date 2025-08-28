//
//  CustomDecoder.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar 
//

import Foundation

//final
class CustomDecoder: JSONDecoder, @unchecked Sendable {
    override init() {
        super.init()
        dateDecodingStrategy = .iso8601
        
//        let formatter = DateFormatter()
//        formatter.dateFormat = "yyyy/MM/dd HH:mm:ss"
//        formatter.timeZone = TimeZone(secondsFromGMT: 0)
//        
//        dateDecodingStrategy = .formatted(DateFormatter)
    }
    
    required init(from decoder: Decoder) throws {
        fatalError("init(from:) has not been implemented")
    }
}
