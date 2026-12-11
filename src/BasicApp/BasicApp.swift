import SwiftUI
import Swinject

@main
struct BasicApp: App {
    private let container: Container

    init() {
        container = makeContainer()
    }

    var body: some Scene {
        WindowGroup {
            ObjectListView(
                viewModel: container.resolve(ObjectListViewModel.self)!,
                detailViewModelFactory: { id in
                    container.resolve(ObjectDetailViewModel.self, argument: id)!
                }
            )
        }
    }
}
