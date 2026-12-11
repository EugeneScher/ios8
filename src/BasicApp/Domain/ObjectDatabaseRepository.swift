import Foundation
import RxSwift

protocol ObjectDatabaseRepository {
    func fetchObjects() -> Observable<[Object]>
    func fetchObject(id: Int) -> Observable<Object?>
    func save(objects: [Object]) -> Observable<Void>
    func save(object: Object) -> Observable<Void>
    func delete(id: Int) -> Observable<Void>
    func deleteAll() -> Observable<Void>
}
