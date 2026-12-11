import Foundation
import RxSwift
import RxCocoa

final class ObjectDetailViewModel: ObservableObject {
    @Published var object: ObjectViewData?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let id: Int
    private let networkRepository: ObjectNetworkRepository
    private let databaseRepository: ObjectDatabaseRepository
    private let disposeBag = DisposeBag()

    init(id: Int, networkRepository: ObjectNetworkRepository, databaseRepository: ObjectDatabaseRepository) {
        self.id = id
        self.networkRepository = networkRepository
        self.databaseRepository = databaseRepository
    }

    func load() {
        isLoading = true
        errorMessage = nil

        networkRepository.fetchObject(id: id)
            .flatMap { [weak self] object -> Observable<Void> in
                guard let self = self else { return .empty() }
                return self.databaseRepository.save(object: object)
            }
            .flatMap { [weak self] _ -> Observable<Object?> in
                guard let self = self else { return .empty() }
                return self.databaseRepository.fetchObject(id: self.id)
            }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] object in
                self?.object = object?.toViewData()
                self?.isLoading = false
            }, onError: { [weak self] error in
                self?.isLoading = false
                self?.errorMessage = "Не удалось загрузить объект: \(error.localizedDescription)"
            })
            .disposed(by: disposeBag)
    }
}
