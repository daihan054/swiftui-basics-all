//
//  NetworkView.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - NetworkView

import SwiftUI

struct NetworkView: View {
    @StateObject private var viewModel = NetworkViewModel()

    var body: some View {
        List(viewModel.posts) { post in
            HStack(alignment: .top) {
                AsyncImage(url: URL(string: "https://picsum.photos/id/\(post.id + 10)/80")) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable()
                            .scaledToFill()
                            .frame(width: 60, height: 60)
                            .clipShape(Circle())
                    case .failure:
                        Image(systemName: "photo")
                    default:
                        ProgressView()
                    }
                }

                VStack(alignment: .leading) {
                    Text(post.title)
                        .font(.headline)
                    Text(post.body)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .padding(.vertical, 4)
        }
        .navigationTitle("Async Posts")
        .task {
            await viewModel.fetchPosts()
        }
    }
}
