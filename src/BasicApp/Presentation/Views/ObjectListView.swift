import SwiftUI

struct ObjectListView: View {
    @StateObject var viewModel: ObjectListViewModel
    let detailViewModelFactory: (Int) -> ObjectDetailViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.objects.isEmpty && !viewModel.isLoading {
                    emptyState
                } else {
                    List {
                        ForEach(viewModel.objects) { item in
                            NavigationLink(value: item.id) {
                                objectRow(item)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Объекты")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        viewModel.refresh()
                    } label: {
                        Label("Обновить", systemImage: "arrow.clockwise")
                    }
                    .disabled(viewModel.isLoading)
                }
            }
            .refreshable {
                viewModel.refresh()
            }
            .overlay {
                if viewModel.isLoading && !viewModel.objects.isEmpty {
                    ProgressView()
                        .padding(16)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
            }
            .alert("Ошибка", isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { if !$0 { viewModel.errorMessage = nil } }
            )) {
                Button("ОК", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
            .navigationDestination(for: Int.self) { id in
                ObjectDetailView(viewModel: detailViewModelFactory(id))
            }
        }
        .onAppear {
            viewModel.onAppear()
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "shippingbox")
                .font(.system(size: 48))
                .foregroundColor(.secondary)
            Text("Список пуст").font(.title3.weight(.semibold))
            Text("Нажмите «Обновить», чтобы загрузить объекты с сервера")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            Button("Обновить") { viewModel.refresh() }
                .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    @ViewBuilder
    private func objectRow(_ item: ObjectViewData) -> some View {
        HStack(spacing: 12) {
            RemoteImageView(urlString: item.imageUrl)
                .frame(width: 64, height: 64)
                .clipped()
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)
                    .lineLimit(2)
                Text(item.subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                HStack(spacing: 8) {
                    Text(item.price)
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(.blue)
                    if item.hasDiscount {
                        Text(item.discountPercentage)
                            .font(.caption2.weight(.bold))
                            .foregroundColor(.green)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.green.opacity(0.12), in: Capsule())
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}
