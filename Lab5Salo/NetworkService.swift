//
//  NetworkService.swift
//  Lab5Salo
//
//  Created by ІПЗ-31/1 on 14.11.2025.
//

import Foundation

final class NetworkService {
    static let shared = NetworkService()
    
    private init() {}
    
    func searchBooks(query: String) async throws -> [Book] {
        let urlString = "https://openlibrary.org/search.json?q=\(query)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let decoded = try JSONDecoder().decode(SearchResponse.self, from: data)
        
        return decoded.docs
    }
}
