import Foundation

struct ObjectListResponseDto: Codable {
    let products: [ObjectDto]
    let total: Int?
    let skip: Int?
    let limit: Int?
}

struct ObjectDto: Codable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double?
    let thumbnail: String
    let images: [String]?
    let brand: String?
    let category: String?
    let rating: Double?
    let stock: Int?

    enum CodingKeys: String, CodingKey {
        case id, title, description, price
        case discountPercentage, thumbnail, images, brand, category, rating, stock
    }
}
