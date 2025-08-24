//
//  MainCoordinatorView.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - MainCoordinatorView (Root navigation container)

import SwiftUI

struct MainCoordinatorView: View {
    @StateObject private var coordinator = MainCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            HomeView(viewModel: HomeViewModel(coordinator: coordinator))
                .navigationDestination(for: MainCoordinator.Screen.self) { screen in
                    switch screen {
                    case .detail(let data):
                        DetailView(viewModel: DetailViewModel(data: data))
                    }
                }
                .sheet(isPresented: $coordinator.showModal) {
                    ModalImageViewer()
                }
        }
        .onOpenURL { url in
            coordinator.handleDeepLink(url: url)
        }
    }
}
