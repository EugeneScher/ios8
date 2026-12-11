import Foundation
import RxSwift

protocol ObjectNetworkRepository {
    func fetchObjects() -> Observable<[Object]>
    func fetchObject(id: Int) -> Observable<Object>
}
