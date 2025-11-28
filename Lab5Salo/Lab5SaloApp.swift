//
//  Lab5SaloApp.swift
//  Lab5Salo
//
//  Created by ІПЗ-31/1 on 14.11.2025.
//

import SwiftUI

@main
struct Lab5SaloApp: App {
    @StateObject private var settings = UserSettings()
    var body: some Scene {
        WindowGroup {
            BooksView()
            // Передаємо налаштування всім дочірнім Views
                            .environmentObject(settings)
                            // Застосовуємо тему глобально
                            .preferredColorScheme(settings.isDarkMode ? .dark : .light)
        }
    }
}
