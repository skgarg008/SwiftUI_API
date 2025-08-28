//
//  ApiRoute.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//
import Foundation

let LIMIT_PER_PAGE = 10

protocol ApiRoute {
    var api: String { get }
//    var method: APiMethods { get }
    var extraHeaders: [String: String] { get }
    func request<T: Decodable>(method: APiMethods, type: T.Type) async throws -> T
}

//Optionals
extension ApiRoute {
    var extraHeaders: [String: String] {
        return [:]
    }
}

//Request
extension ApiRoute {
    func request<T: Decodable>(method: APiMethods = .get, type: T.Type = T.self) async throws -> T {
        return try await APiManager.shared.api(api: api, type: type, method: method, headers: extraHeaders)
    }
}
