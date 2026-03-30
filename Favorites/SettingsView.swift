//
//  SettingsView.swift
//  Favorites
//
//  Created by user287259 on 3/29/26.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    var body: some View {
        NavigationView {
            Form {
                Toggle("Dark Mode", isOn: $viewModel.isDarkMode)
                
                Button("Clear All Favorites", role: .destructive) {
                    viewModel.clearAllFavorites()
                }
            }
            .navigationTitle("Settings")
        }
    }
}
