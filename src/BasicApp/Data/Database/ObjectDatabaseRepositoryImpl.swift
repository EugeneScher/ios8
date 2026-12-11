import Foundation
import RxSwift
import RealmSwift

final class ObjectRealmRepository: ObjectDatabaseRepository {
    private let scheduler = ConcurrentDispatchQueueScheduler(qos: .background)

    // MARK: - Read

    func fetchObjects() -> Observable<[Object]> {
        Observable.create { observer in
            do {
                let realm = try Realm()
                let entities = Array(realm.objects(ObjectEntity.self))
                let objects = entities.map { $0.toDomain() }
                AppLogger.info("Загружено из БД: \(objects.count) объектов", category: "Database")
                observer.onNext(objects)
                observer.onCompleted()
            } catch {
                AppLogger.error("Ошибка чтения из БД: \(error.localizedDescription)", category: "Database")
                observer.onError(error)
            }
            return Disposables.create()
        }
        .subscribe(on: scheduler)
    }

    func fetchObject(id: Int) -> Observable<Object?> {
        Observable.create { observer in
            do {
                let realm = try Realm()
                let object = realm.object(ofType: ObjectEntity.self, forPrimaryKey: id)?.toDomain()
                AppLogger.info("Загружен из БД объект id=\(id): \(object == nil ? "не найден" : "ок")", category: "Database")
                observer.onNext(object)
                observer.onCompleted()
            } catch {
                AppLogger.error("Ошибка чтения из БД: \(error.localizedDescription)", category: "Database")
                observer.onError(error)
            }
            return Disposables.create()
        }
        .subscribe(on: scheduler)
    }

    // MARK: - Create / Update

    func save(objects: [Object]) -> Observable<Void> {
        Observable.create { observer in
            do {
                let realm = try Realm()
                try realm.write {
                    realm.delete(realm.objects(ObjectEntity.self))
                    for object in objects where object.isValid {
                        realm.add(object.toEntity(), update: .modified)
                    }
                }
                AppLogger.info("Сохранено в БД: \(objects.count) объектов", category: "Database")
                observer.onNext(())
                observer.onCompleted()
            } catch {
                AppLogger.error("Ошибка сохранения в БД: \(error.localizedDescription)", category: "Database")
                observer.onError(error)
            }
            return Disposables.create()
        }
        .subscribe(on: scheduler)
    }

    func save(object: Object) -> Observable<Void> {
        Observable.create { observer in
            do {
                let realm = try Realm()
                try realm.write {
                    realm.add(object.toEntity(), update: .modified)
                }
                AppLogger.info("Сохранён в БД объект id=\(object.id)", category: "Database")
                observer.onNext(())
                observer.onCompleted()
            } catch {
                AppLogger.error("Ошибка сохранения в БД: \(error.localizedDescription)", category: "Database")
                observer.onError(error)
            }
            return Disposables.create()
        }
        .subscribe(on: scheduler)
    }

    // MARK: - Delete

    func delete(id: Int) -> Observable<Void> {
        Observable.create { observer in
            do {
                let realm = try Realm()
                if let entity = realm.object(ofType: ObjectEntity.self, forPrimaryKey: id) {
                    try realm.write {
                        realm.delete(entity)
                    }
                    AppLogger.info("Удалён из БД объект id=\(id)", category: "Database")
                }
                observer.onNext(())
                observer.onCompleted()
            } catch {
                AppLogger.error("Ошибка удаления из БД: \(error.localizedDescription)", category: "Database")
                observer.onError(error)
            }
            return Disposables.create()
        }
        .subscribe(on: scheduler)
    }

    func deleteAll() -> Observable<Void> {
        Observable.create { observer in
            do {
                let realm = try Realm()
                try realm.write {
                    realm.delete(realm.objects(ObjectEntity.self))
                }
                AppLogger.info("БД очищена", category: "Database")
                observer.onNext(())
                observer.onCompleted()
            } catch {
                AppLogger.error("Ошибка очистки БД: \(error.localizedDescription)", category: "Database")
                observer.onError(error)
            }
            return Disposables.create()
        }
        .subscribe(on: scheduler)
    }
}
