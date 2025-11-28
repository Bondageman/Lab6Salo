import SwiftUI

struct BooksView: View {
    @StateObject private var vm = BooksViewModel()
    @EnvironmentObject var settings: UserSettings
    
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
                    ProgressView().padding()
                }
                
                List(vm.books) { book in
                    NavigationLink(destination: BookDetailView(book: book)) {
                        VStack(alignment: .leading) {
                            Text(book.title ?? "No Title")
                                .font(.system(size: 17 * settings.fontSizeMultiplier, weight: .semibold))
                            
                            Text(book.author_name?.joined(separator: ", ") ?? "Unknown author")
                                .font(.system(size: 15 * settings.fontSizeMultiplier, weight: .regular))
                                .foregroundColor(.secondary)
                            
                            if let year = book.first_publish_year {
                                Text("Рік: \(year)")
                                    .font(.system(size: 12 * settings.fontSizeMultiplier, weight: .regular))
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
            }
            .navigationTitle("OpenLibrary Search")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: SettingsView()) {
                        Image(systemName: "gearshape.fill")
                    }
                }
            }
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
