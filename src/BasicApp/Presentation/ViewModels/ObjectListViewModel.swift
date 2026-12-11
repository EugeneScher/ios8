import Foundation
import RxSwift
import RxCocoa

final class ObjectListViewModel: ObservableObject {
    @Published var objects: [ObjectViewData] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let networkRepository: ObjectNetworkRepository
    private let databaseRepository: ObjectDatabaseRepository
    private let disposeBag = DisposeBag()

    init(networkRepository: ObjectNetworkRepository, databaseRepository: ObjectDatabaseRepository) {
        self.networkRepository = networkRepository
        self.databaseRepository = databaseRepository
    }

    func onAppear() {
        loadFromDatabase()
    }

    func refresh() {
        isLoading = true
        errorMessage = nil

        networkRepository.fetchObjects()
            .flatMap { [weak self] objects -> Observable<Void> in
                guard let self = self else { return .empty() }
                return self.databaseRepository.save(objects: objects)
            }
            .flatMap { [weak self] _ -> Observable<[Object]> in
                guard let self = self else { return .empty() }
                return self.databaseRepository.fetchObjects()
            }
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] objects in
                self?.objects = objects.map { $0.toViewData() }
                self?.isLoading = false
            }, onError: { [weak self] error in
                self?.isLoading = false
                self?.errorMessage = "Не удалось обновить данные: \(error.localizedDescription)"
            })
            .disposed(by: disposeBag)
    }

    private func loadFromDatabase() {
        isLoading = true
        databaseRepository.fetchObjects()
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] objects in
                self?.objects = objects.map { $0.toViewData() }
                self?.isLoading = false
            }, onError: { [weak self] error in
                self?.isLoading = false
                self?.errorMessage = "Ошибка базы данных: \(error.localizedDescription)"
            })
            .disposed(by: disposeBag)
    }
}
