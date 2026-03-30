//
//  HomeView.swift
//  Favorites
//
//  Created by user287259 on 3/29/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    var body: some View {
        NavigationView {
            List {
                Section("Cities") {
                    ForEach(viewModel.cities) { city in
                        GeometryReader { geo in
                            ZStack(alignment: .bottomLeading) {
                                Image(city.cityImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: geo.size.width, height: 140)
                                    .clipped()

                                LinearGradient(
                                    gradient: Gradient(colors: [.clear, .black.opacity(0.7)]),
                                    startPoint: .center,
                                    endPoint: .bottom
                                )
                                .frame(width: geo.size.width, height: 140)

                                HStack {
                                    Text(city.cityName)
                                        .font(.headline)
                                        .foregroundColor(.white)

                                    Spacer()

                                    Button {
                                        viewModel.toggleCityFavorite(city)
                                    } label: {
                                        Image(systemName: city.isFavorite ? "heart.fill" : "heart")
                                            .foregroundColor(.red)
                                            .padding(10)
                                            .background(Color.white.opacity(0.9))
                                            .clipShape(Circle())
                                    }
                                    .buttonStyle(.plain)
                                }
                                .padding()
                                .frame(width: geo.size.width)
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .frame(height: 140)
                        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                        .listRowBackground(Color.clear)
                    }
                }
                Section("Hobbies") {
                    ForEach(viewModel.hobbies) { hobby in
                        HStack {
                            Text(hobby.hobbyIcon)
                                .font(.title2)
                            
                            Text(hobby.hobbyName)
                            
                            Spacer()
                            
                            Button {
                                viewModel.toggleHobbyFavorite(hobby)
                            } label: {
                                Image(systemName: hobby.isFavorite ? "heart.fill" : "heart")
                                    .foregroundColor(.red)
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.vertical, 4)
                    }
                }
                
                Section("Books") {
                    ForEach(viewModel.books) { book in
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
                                Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                                    .foregroundColor(.red)
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Home")
        }
    }
}
