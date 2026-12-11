import Foundation
import RxSwift
import Alamofire

final class ObjectAlamofireRepository: ObjectNetworkRepository {
    private enum API {
        static let baseURL = "https://dummyjson.com/products"
        static let limit = 20
        static let maxSkip = 80
    }

    private let scheduler = ConcurrentDispatchQueueScheduler(qos: .background)

    func fetchObjects() -> Observable<[Object]> {
        Observable.create { observer in
            let skip = Int.random(in: 0...API.maxSkip)
            let url = "\(API.baseURL)?limit=\(API.limit)&skip=\(skip)"

            let request = AF.request(url, method: .get)
                .validate(statusCode: 200..<300)
                .responseDecodable(of: ObjectListResponseDto.self) { response in
                    switch response.result {
                    case .success(let dto):
                        let objects = dto.toDomain()
                        AppLogger.info("Получено с сервера: \(objects.count) объектов", category: "Network")
                        observer.onNext(objects)
                        observer.onCompleted()
                    case .failure(let error):
                        AppLogger.error("Ошибка получения списка: \(error.localizedDescription)", category: "Network")
                        observer.onError(error)
                    }
                }

            return Disposables.create { request.cancel() }
        }
        .subscribe(on: scheduler)
    }

    func fetchObject(id: Int) -> Observable<Object> {
        Observable.create { observer in
            let request = AF.request("\(API.baseURL)/\(id)", method: .get)
                .validate(statusCode: 200..<300)
                .responseDecodable(of: ObjectDto.self) { response in
                    switch response.result {
                    case .success(let dto):
                        let object = dto.toDomain()
                        AppLogger.info("Получен с сервера объект id=\(object.id)", category: "Network")
                        observer.onNext(object)
                        observer.onCompleted()
                    case .failure(let error):
                        AppLogger.error("Ошибка получения объекта id=\(id): \(error.localizedDescription)", category: "Network")
                        observer.onError(error)
                    }
                }

            return Disposables.create { request.cancel() }
        }
        .subscribe(on: scheduler)
    }
}
