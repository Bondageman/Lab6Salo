import SwiftUI

struct BookDetailView: View {
    let book: Book

    var coverURL: URL? {
        if let coverID = book.cover_i {
            return URL(string: "https://covers.openlibrary.org/b/id/\(coverID)-L.jpg")
        }
        return nil
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // Фото книги
                if let url = coverURL {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 250)
                            .cornerRadius(12)
                            .shadow(radius: 5)
                    } placeholder: {
                        ProgressView()
                    }
                } else {
                    Image(systemName: "book.closed")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150)
                        .foregroundColor(.gray)
                }

                // Заголовок
                Text(book.title ?? "No Title")
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Автор
                Text(book.author_name?.joined(separator: ", ") ?? "Unknown author")
                    .font(.headline)
                    .foregroundColor(.secondary)

                // Рік
                Text("First published: \(book.first_publish_year ?? 0)")
                    .font(.subheadline)

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Book Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}


