//
//  DataManager.swift
//  Lab5Salo
//
//  Created by Volodymyr on 28.11.2025.
//

import Foundation

class DataManager {
    static let shared = DataManager()
    private let fileName = "favorite_books.json"
    
    private init() {}
    
    private var fileURL: URL {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documents.appendingPathComponent(fileName)
    }
    
    func loadFavorites() -> [Book] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return [] }
        
        do {
            let data = try Data(contentsOf: fileURL)
            let books = try JSONDecoder().decode([Book].self, from: data)
            return books
        } catch {
            print("Помилка читання файлу: \(error)")
            return []
        }
    }
    
    func isFavorite(book: Book) -> Bool {
        let favorites = loadFavorites()
        return favorites.contains(where: { $0.key == book.key })
    }
    
    func toggleFavorite(book: Book) {
        var favorites = loadFavorites()
        
        if let index = favorites.firstIndex(where: { $0.key == book.key }) {
            favorites.remove(at: index)
            print("Книгу видалено з вибраного.")
        } else {
            favorites.append(book)
            print("Книгу додано у вибране.")
        }
        
        save(books: favorites)
    }
    
    private func save(books: [Book]) {
        do {
            let data = try JSONEncoder().encode(books)
            try data.write(to: fileURL)
        } catch {
            print("Помилка запису: \(error)")
        }
    }
}
