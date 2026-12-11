import Foundation

struct Object: Identifiable, Equatable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let discountPercentage: Double?
    let imageUrl: String
    let images: [String]
    let brand: String
    let category: String
    let rating: Double
    let stock: Int

    var isValid: Bool {
        id > 0
            && !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && price >= 0
            && rating >= 0
    }
}
