// MARK: - GridView
// Mimics vertical and horizontal UICollectionView using LazyVGrid and LazyHGrid

import SwiftUI

struct GridView: View {
    private let items = Array(1...20).map { "Item \($0)" }
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]
    private let rows = [GridItem(.fixed(100)), GridItem(.fixed(100))]

    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                verticalCollectionView

                Divider().padding(.horizontal)

                horizontalCollectionView
            }
            .padding()
        }
        .navigationTitle("Grid Demo")
    }

    // MARK: - Vertical UICollectionView Equivalent

    private var verticalCollectionView: some View {
        VStack(alignment: .leading) {
            Text("Vertical Grid (2 Columns)")
                .font(.headline)

            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(items, id: \.self) { item in
                    collectionItem(title: item)
                }
            }
        }
    }

    // MARK: - Horizontal UICollectionView Equivalent

    private var horizontalCollectionView: some View {
        VStack(alignment: .leading) {
            Text("Horizontal Grid (2 Rows)")
                .font(.headline)

            ScrollView(.horizontal) {
                LazyHGrid(rows: rows, spacing: 16) {
                    ForEach(items, id: \.self) { item in
                        collectionItem(title: item)
                    }
                }
                .frame(height: 220)
            }
        }
    }

    // MARK: - Shared Item View

    private func collectionItem(title: String) -> some View {
        Text(title)
            .frame(width: 100, height: 100)
            .background(Color.blue.opacity(0.2))
            .cornerRadius(12)
    }
}
