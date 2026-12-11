import SwiftUI

struct ObjectDetailView: View {
    @StateObject var viewModel: ObjectDetailViewModel

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        ScrollView {
            if let object = viewModel.object {
                VStack(alignment: .leading, spacing: 16) {
                    RemoteImageView(urlString: object.imageUrl)
                        .frame(maxWidth: .infinity)
                        .frame(height: 260)
                        .clipped()
                        .cornerRadius(12)

                    VStack(alignment: .leading, spacing: 8) {
                        Text(object.title)
                            .font(.title2.weight(.bold))
                        Text(object.subtitle)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text(object.price)
                            .font(.title.weight(.bold))
                            .foregroundColor(.blue)
                        Spacer()
                        if object.hasDiscount {
                            Text(object.discountPercentage)
                                .font(.headline.weight(.bold))
                                .foregroundColor(.green)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.green.opacity(0.12), in: Capsule())
                        }
                    }

                    HStack(spacing: 6) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(object.rating)
                            .font(.subheadline.weight(.semibold))
                        Text("/ 5")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    LazyVGrid(columns: columns, spacing: 12) {
                        infoCard(title: "Бренд", value: object.brand, systemImage: "tag")
                        infoCard(title: "Категория", value: object.category, systemImage: "square.grid.2x2")
                        infoCard(title: "Рейтинг", value: object.rating, systemImage: "star")
                        infoCard(title: "В наличии", value: object.stock, systemImage: "shippingbox")
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Описание")
                            .font(.headline)
                        Text(object.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }

                    if !object.images.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Фотографии")
                                .font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    ForEach(object.images, id: \.self) { url in
                                        RemoteImageView(urlString: url)
                                            .frame(width: 140, height: 140)
                                            .clipped()
                                            .cornerRadius(10)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
            } else if viewModel.isLoading {
                ProgressView("Загрузка...")
                    .frame(maxWidth: .infinity, minHeight: 300)
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text("Нет данных об объекте")
                        .foregroundColor(.secondary)
                    Button("Повторить") { viewModel.load() }
                        .buttonStyle(.borderedProminent)
                }
                .frame(maxWidth: .infinity, minHeight: 300)
            }
        }
        .navigationTitle("Подробности")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            viewModel.load()
        }
        .alert("Ошибка", isPresented: Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )) {
            Button("ОК", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    @ViewBuilder
    private func infoCard(title: String, value: String, systemImage: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Image(systemName: systemImage)
                Text(title)
                    .font(.caption)
            }
            .foregroundColor(.secondary)
            Text(value)
                .font(.subheadline.weight(.semibold))
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
    }
}
