import Foundation
import Combine

enum SortOption: String, CaseIterable, Identifiable {
    case titleAZ = "Назва (A-Z)"
    case titleZA = "Назва (Z-A)"
    case yearNewest = "Спочатку нові"
    case yearOldest = "Спочатку старі"
    
    var id: String { self.rawValue }
}

@MainActor
final class BooksViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var searchQuery: String = ""
    @Published var isLoading = false
    
  
    @Published var sortOption: SortOption = .titleAZ {
        didSet {
            sortBooks()
        }
    }
    
    let service = NetworkService.shared
    let dataManager = DataManager.shared
        
        init() {
            self.books = dataManager.loadFavorites()
        }
        
        func search() async {
            guard !searchQuery.isEmpty else { return }
            
            let cleanedQuery = searchQuery.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? searchQuery
            
            isLoading = true
            
            do {
                let result = try await service.searchBooks(query: cleanedQuery)
                self.books = result
                self.sortBooks()
            } catch {
                print("Error: \(error.localizedDescription)")
            }
            
            isLoading = false
        }
    
//    func search() async {
//        guard !searchQuery.isEmpty else { return }
//        
//        let cleanedQuery = searchQuery.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? searchQuery
//        
//        isLoading = true
//        
//        do {
//            let result = try await service.searchBooks(query: cleanedQuery)
//            self.books = result
//            self.sortBooks()
//        } catch {
//            print("Error: \(error.localizedDescription)")
//        }
//        
//        isLoading = false
//    }
    
    private func sortBooks() {
        switch sortOption {
        case .titleAZ:
            books.sort { ($0.title ?? "") < ($1.title ?? "") }
        case .titleZA:
            books.sort { ($0.title ?? "") > ($1.title ?? "") }
        case .yearNewest:
            books.sort { ($0.first_publish_year ?? 0) > ($1.first_publish_year ?? 0) }
        case .yearOldest:
            books.sort { ($0.first_publish_year ?? Int.max) < ($1.first_publish_year ?? Int.max) }
        }
    }
}

