import SwiftUI

struct BooksView: View {
    @StateObject private var vm = BooksViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Введіть назву книги", text: $vm.searchQuery)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onSubmit {
                            Task { await vm.search() }
                        }
                    
                    Button {
                        Task { await vm.search() }
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .padding(8)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(8)
                    }
                    
                    Menu {
                        Picker("Сортування", selection: $vm.sortOption) {
                            ForEach(SortOption.allCases) { option in
                                Label(option.rawValue, systemImage: getIcon(for: option))
                                    .tag(option)
                            }
                        }
                    } label: {
                        Image(systemName: "arrow.up.arrow.down.circle")
                            .font(.title2)
                    }
                }
                .padding()
                
                if vm.isLoading {
                    ProgressView()
                        .padding()
                }
                
                List(vm.books) { book in
                    NavigationLink(destination: BookDetailView(book: book)) {
                        VStack(alignment: .leading) {
                            Text(book.title ?? "No Title")
                                .font(.headline)
                            Text(book.author_name?.joined(separator: ", ") ?? "Unknown author")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            if let year = book.first_publish_year {
                                Text("Рік: \(year)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
            }
            .navigationTitle("OpenLibrary Search")
        }
    }
    
    func getIcon(for option: SortOption) -> String {
        switch option {
        case .titleAZ, .yearOldest: return "arrow.down"
        case .titleZA, .yearNewest: return "arrow.up"
        }
    }
}

#Preview {
    BooksView()
}
