//
//  APiManager.swift
//  SwiftUI_API
//
//  Created by Sandeep Kumar on 28/08/25.
//
import Foundation
import Network

class APiManager {
    private let baseUrl: String
    private let session: URLSession
    private let decoder = CustomDecoder()
    let monitor = NWPathMonitor()

    static var shared = APiManager("https://jsonplaceholder.typicode.com")
    
    private init(_ baseApi: String = "", session: URLSession = .shared) {
        self.session = session
        self.baseUrl = baseApi
        
        monitor.pathUpdateHandler = {
            path in
            if path.status == .satisfied {
                print("Internet available")
            } else {
                print("No internet connection")
            }
        }
        let queue = DispatchQueue(label: "NetworkMonitor")
        monitor.start(queue: queue)
    }
    
    func api<T: Decodable>(
        api: String,
        type: T.Type = T.self,
        method: APiMethods = .get,
        headers: [String: String] = [:]
    ) async throws -> T {
        
        guard let url = URL(string: baseUrl + api) else {
            throw APiError.invalidUrl
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
//        urlRequest.httpBody = try? JSONSerialization.data(withJSONObject: headers, options: [])
        
        let defaultHeaders = [
            "Content-Type": "application/json",
            "Accept": "application/json",
//            "Language": "en",
//            "OS": "iOS",
//            "TimeZone": TimeZone.timeZoneDataVersion
        ]
        
        urlRequest.allHTTPHeaderFields = defaultHeaders.merging(headers) { _, new in new }
        print("Url : ", urlRequest.description)
        
        let (data, responce) = try await session.data(for: urlRequest)
        guard let responce = responce as? HTTPURLResponse, 200...300 ~= responce.statusCode else {
            throw APiError.invalidResponce
        }
        let result = try decoder.decode(T.self, from: data)
        return result
    }
}

