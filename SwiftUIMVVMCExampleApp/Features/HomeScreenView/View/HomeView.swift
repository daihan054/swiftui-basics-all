//
//  HomeView.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - HomeView

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel
    @State private var userName: String = "Boss"

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome, boss 👑")
                .font(.title)

            TextField("Enter text", text: $viewModel.input)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)

            Button("Go to Detail") {
                viewModel.goToDetail()
            }

            Button("Open Modal") {
                viewModel.openModal()
            }

            NavigationLink("Go to Network List", destination: NetworkView())
            NavigationLink("Go to Grid View", destination: GridView())
            NavigationLink("Edit Name (Binding)", destination: NameEditorView(name: $userName))
            Button("Simulate Deep Link") {
                viewModel.simulateDeepLink()
            }

            Divider()

            Text("Live name: \(userName)")
                .font(.footnote)
                .foregroundColor(.blue)
        }
        .padding()
        .navigationTitle("Home")
    }
}
