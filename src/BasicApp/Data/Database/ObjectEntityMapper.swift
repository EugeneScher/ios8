import Foundation
import RealmSwift

// MARK: - Entity -> Domain

extension ObjectEntity {
    func toDomain() -> Object {
        Object(
            id: id,
            title: title,
            description: objectDescription,
            price: price,
            discountPercentage: discountPercentage,
            imageUrl: imageUrl,
            images: Array(images),
            brand: brand,
            category: category,
            rating: rating,
            stock: stock
        )
    }
}

// MARK: - Domain -> Entity

extension Object {
    func toEntity() -> ObjectEntity {
        let entity = ObjectEntity()
        entity.id = id
        entity.title = title
        entity.objectDescription = description
        entity.price = price
        entity.discountPercentage = discountPercentage ?? 0
        entity.imageUrl = imageUrl
        entity.images.append(objectsIn: images)
        entity.brand = brand
        entity.category = category
        entity.rating = rating
        entity.stock = stock
        return entity
    }
}
