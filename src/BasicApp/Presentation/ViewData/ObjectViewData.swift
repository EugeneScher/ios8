import Foundation

struct ObjectViewData: Identifiable, Equatable {
    let id: Int
    let title: String
    let subtitle: String
    let imageUrl: String
    let description: String
    let price: String
    let discountPercentage: String
    let hasDiscount: Bool
    let images: [String]
    let brand: String
    let category: String
    let rating: String
    let stock: String

    var thumbnailURL: URL? {
        URL(string: imageUrl)
    }
}
