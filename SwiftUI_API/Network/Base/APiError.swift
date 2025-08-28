//
//  APiError.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//
import Foundation

enum APiError: Error {
    case invalidUrl
    case invalidResponce
    case error(error: String?)
}


enum APiMethods: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
    case patch = "PATCH"
}
