//
//  FavoritesView.swift
//  Favorites
//
//  Created by user287259 on 3/29/26.
//
import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    var body: some View {
        NavigationView {
            List {
                if !viewModel.favoriteCities.isEmpty {
                    Section("Favorite Cities") {
                        ForEach(viewModel.favoriteCities) { city in
                            HStack {
                                Text(city.cityName)
                                Spacer()
                                Button {
                                    viewModel.toggleCityFavorite(city)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                
                if !viewModel.favoriteHobbies.isEmpty {
                    Section("Favorite Hobbies") {
                        ForEach(viewModel.favoriteHobbies) { hobby in
                            HStack {
                                Text(hobby.hobbyIcon)
                                Text(hobby.hobbyName)
                                Spacer()
                                Button {
                                    viewModel.toggleHobbyFavorite(hobby)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                
                if !viewModel.favoriteBooks.isEmpty {
                    Section("Favorite Books") {
                        ForEach(viewModel.favoriteBooks) { book in
                            HStack(alignment: .top) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(book.bookTitle)
                                        .font(.headline)
                                    Text(book.bookAuthor)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                Button {
                                    viewModel.toggleBookFavorite(book)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                
                if viewModel.favoriteCities.isEmpty &&
                    viewModel.favoriteHobbies.isEmpty &&
                    viewModel.favoriteBooks.isEmpty {
                    Text("No favorites yet.")
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Favorites")
        }
    }
}
