import Foundation

struct SearchResponse: Decodable {
    let docs: [Book]
}

struct Book: Decodable, Identifiable {
    var id: String { key }
    let key: String
    let title: String?
    let author_name: [String]?
    let first_publish_year: Int?
    let cover_i: Int?
}
