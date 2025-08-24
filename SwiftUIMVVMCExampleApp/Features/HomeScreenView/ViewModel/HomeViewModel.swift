//
//  HomeViewModel.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - HomeViewModel

import Foundation

class HomeViewModel: ObservableObject {
    @Published var input: String = "Default"

    private unowned let coordinator: MainCoordinator

    init(coordinator: MainCoordinator) {
        self.coordinator = coordinator
    }

    func goToDetail() {
        coordinator.navigateToDetail(data: input)
    }

    func openModal() {
        coordinator.openModal()
    }

    func simulateDeepLink() {
        if let url = URL(string: "myapp://detail/sampleData") {
            coordinator.handleDeepLink(url: url)
        }
    }
}
