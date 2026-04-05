//
//  BundleService.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Foundation

protocol BundleServiceProvider {
    func load<T: Decodable>(fileName: String, dateStrategy: JSONDecoder.DateDecodingStrategy) async throws -> T
}

struct BundleService: BundleServiceProvider {
    enum BundleError: Error {
        case fileNotFound
        case decodingError(Error)
    }
    
    func load<T: Decodable>(fileName: String, dateStrategy: JSONDecoder.DateDecodingStrategy) async throws -> T {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            throw BundleError.fileNotFound
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = dateStrategy
            return try decoder.decode(T.self, from: data)
        } catch {
            throw BundleError.decodingError(error)
        }
    }
}
