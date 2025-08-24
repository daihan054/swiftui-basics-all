//
//  Post.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - NetworkViewModel

import Foundation

struct Post: Identifiable, Codable {
    let id: Int
    let title: String
    let body: String
}

@MainActor
class NetworkViewModel: ObservableObject {
    @Published var posts: [Post] = []

    func fetchPosts() async {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts?_limit=10") else { return }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            posts = try JSONDecoder().decode([Post].self, from: data)
        } catch {
            print("Networking Error:", error.localizedDescription)
        }
    }
}
