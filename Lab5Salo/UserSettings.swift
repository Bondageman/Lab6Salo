//
//  UserSettings.swift
//  Lab5Salo
//
//  Created by Volodymyr on 28.11.2025.
//

import SwiftUI
import Combine

class UserSettings: ObservableObject {
    @Published var isDarkMode: Bool {
        didSet {
            UserDefaults.standard.set(isDarkMode, forKey: "isDarkMode")
        }
    }
    
    @Published var fontSizeMultiplier: Double {
        didSet {
            UserDefaults.standard.set(fontSizeMultiplier, forKey: "fontSizeMultiplier")
        }
    }
    
    init() {
        self.isDarkMode = UserDefaults.standard.bool(forKey: "isDarkMode")
        
        let savedSize = UserDefaults.standard.double(forKey: "fontSizeMultiplier")
        self.fontSizeMultiplier = savedSize == 0 ? 1.0 : savedSize
    }
}
