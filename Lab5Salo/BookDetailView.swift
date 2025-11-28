import SwiftUI

struct BookDetailView: View {
    let book: Book
    @EnvironmentObject var settings: UserSettings
    
    @State private var isLiked: Bool = false

    var coverURL: URL? {
        if let coverID = book.cover_i {
            return URL(string: "https://covers.openlibrary.org/b/id/\(coverID)-L.jpg")
        }
        return nil
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let url = coverURL {
                     AsyncImage(url: url) { image in
                         image.resizable().scaledToFit()
                             .frame(maxWidth: 250).cornerRadius(12).shadow(radius: 5)
                     } placeholder: { ProgressView() }
                 } else {
                     Image(systemName: "book.closed")
                         .resizable().scaledToFit().frame(width: 150).foregroundColor(.gray)
                 }

                Button(action: {
                    toggleLike()
                }) {
                    HStack {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .foregroundColor(isLiked ? .red : .gray)
                            .font(.title)
                        Text(isLiked ? "У вибраному" : "Вподобати")
                            .foregroundColor(.primary)
                    }
                    .padding(10)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                
                // Заголовок
                Text(book.title ?? "No Title")
                    .font(.system(size: 28 * settings.fontSizeMultiplier))
                    .bold()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Автор
                Text(book.author_name?.joined(separator: ", ") ?? "Unknown author")
                    .font(.system(size: 20 * settings.fontSizeMultiplier))
                    .foregroundColor(.secondary)

                Text("First published: \(book.first_publish_year ?? 0)")
                    .font(.system(size: 16 * settings.fontSizeMultiplier))

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Деталі книги")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink(destination: SettingsView()) {
                    Image(systemName: "gearshape.fill")
                }
            }
        }
        .onAppear {
            checkLikeStatus()
        }
    }
    
    private func checkLikeStatus() {
        isLiked = DataManager.shared.isFavorite(book: book)
    }
    
    private func toggleLike() {
        DataManager.shared.toggleFavorite(book: book)
        
        withAnimation {
            checkLikeStatus()
        }
    }
}
