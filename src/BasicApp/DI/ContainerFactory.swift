import Foundation
import Swinject

func makeContainer() -> Container {
    let container = Container()

    container.register(ObjectNetworkRepository.self) { _ in
        ObjectAlamofireRepository()
    }

    container.register(ObjectDatabaseRepository.self) { _ in
        ObjectRealmRepository()
    }

    container.register(ObjectListViewModel.self) { resolver in
        ObjectListViewModel(
            networkRepository: resolver.resolve(ObjectNetworkRepository.self)!,
            databaseRepository: resolver.resolve(ObjectDatabaseRepository.self)!
        )
    }

    container.register(ObjectDetailViewModel.self) { (resolver, id: Int) in
        ObjectDetailViewModel(
            id: id,
            networkRepository: resolver.resolve(ObjectNetworkRepository.self)!,
            databaseRepository: resolver.resolve(ObjectDatabaseRepository.self)!
        )
    }

    return container
}
