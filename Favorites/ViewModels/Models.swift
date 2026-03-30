import Foundation

struct CityModel: Identifiable {
    let id: Int
    let cityName: String
    let cityImage: String
    var isFavorite: Bool
}

struct HobbyModel: Identifiable {
    let id: Int
    let hobbyName: String
    let hobbyIcon: String
    var isFavorite: Bool
}

struct BookModel: Identifiable {
    let id: Int
    let bookTitle: String
    let bookAuthor: String
    var isFavorite: Bool
}
