import SwiftUI

struct SettingsView: View {
    // Отримуємо доступ до налаштувань
    @EnvironmentObject var settings: UserSettings

    var body: some View {
        Form {
            // Секція зовнішнього вигляду
            Section(header: Text("Зовнішній вигляд")) {
                Toggle(isOn: $settings.isDarkMode) {
                    // Ліва частина перемикача (текст та іконка)
                    HStack {
                        // Динамічна іконка: сонце для світлої, місяць для темної
                        Image(systemName: settings.isDarkMode ? "moon.fill" : "sun.max.fill")
                            .foregroundColor(settings.isDarkMode ? .purple : .orange)
                        Text("Темна тема")
                    }
                }
            }
            
            // Секція налаштування тексту
            Section(header: Text("Текст")) {
                VStack(alignment: .leading) {
                    Text("Розмір шрифту: \(String(format: "%.1f", settings.fontSizeMultiplier))x")
                    HStack {
                        Text("A").font(.footnote)
                        Slider(value: $settings.fontSizeMultiplier, in: 0.8...1.5, step: 0.1)
                        Text("A").font(.title)
                    }
                }
            }
        }
        .navigationTitle("Налаштування")
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(UserSettings())
    }
}

#Preview {
    BooksView()
}

