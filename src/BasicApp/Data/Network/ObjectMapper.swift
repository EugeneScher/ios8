import Foundation

// MARK: - Dto -> Domain

extension ObjectDto {
    func toDomain() -> Object {
        Object(
            id: id,
            title: title,
            description: description,
            price: price,
            discountPercentage: discountPercentage,
            imageUrl: thumbnail,
            images: images ?? [],
            brand: brand ?? "",
            category: category ?? "",
            rating: rating ?? 0,
            stock: stock ?? 0
        )
    }
}

extension ObjectListResponseDto {
    func toDomain() -> [Object] {
        products.map { $0.toDomain() }
    }
}

// MARK: - Domain -> Dto

extension Object {
    func toDto() -> ObjectDto {
        ObjectDto(
            id: id,
            title: title,
            description: description,
            price: price,
            discountPercentage: discountPercentage,
            thumbnail: imageUrl,
            images: images,
            brand: brand,
            category: category,
            rating: rating,
            stock: stock
        )
    }
}
