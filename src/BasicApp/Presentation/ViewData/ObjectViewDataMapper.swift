import Foundation

// MARK: - Domain -> ViewData

extension Object {
    func toViewData() -> ObjectViewData {
        ObjectViewData(
            id: id,
            title: title,
            subtitle: [brand, category.capitalized].filter { !$0.isEmpty }.joined(separator: " • "),
            imageUrl: imageUrl,
            description: description,
            price: String(format: "$%.2f", price),
            discountPercentage: String(format: "-%.0f%%", discountPercentage ?? 0),
            hasDiscount: (discountPercentage ?? 0) > 0,
            images: images,
            brand: brand.isEmpty ? "—" : brand,
            category: category.isEmpty ? "—" : category.capitalized,
            rating: String(format: "%.1f", rating),
            stock: "\(stock)"
        )
    }
}

// MARK: - ViewData -> Domain

extension ObjectViewData {
    func toDomain() -> Object {
        let cleanPrice = price.replacingOccurrences(of: "$", with: "")
        let cleanDiscount = discountPercentage
            .replacingOccurrences(of: "%", with: "")
            .replacingOccurrences(of: "-", with: "")

        return Object(
            id: id,
            title: title,
            description: description,
            price: Double(cleanPrice) ?? 0,
            discountPercentage: hasDiscount ? Double(cleanDiscount) : 0,
            imageUrl: imageUrl,
            images: images,
            brand: brand == "—" ? "" : brand,
            category: category == "—" ? "" : category,
            rating: Double(rating) ?? 0,
            stock: Int(stock) ?? 0
        )
    }
}
