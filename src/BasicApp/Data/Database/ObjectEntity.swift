import Foundation
import RealmSwift

final class ObjectEntity: RealmSwift.Object {
    @Persisted(primaryKey: true) var id: Int = 0
    @Persisted var title: String = ""
    @Persisted var objectDescription: String = ""
    @Persisted var price: Double = 0
    @Persisted var discountPercentage: Double = 0
    @Persisted var imageUrl: String = ""
    @Persisted var images: List<String> = List<String>()
    @Persisted var brand: String = ""
    @Persisted var category: String = ""
    @Persisted var rating: Double = 0
    @Persisted var stock: Int = 0
}
