//
//  MainCoordinator.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - Main Coordinator (Handles all navigation paths)

import SwiftUI

class MainCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var showModal = false

    func navigateToDetail(data: String) {
        path.append(Screen.detail(data))
    }

    func openModal() {
        showModal = true
    }

    func handleDeepLink(url: URL) {
        if url.pathComponents.contains("detail") {
            let value = url.lastPathComponent
            navigateToDetail(data: "From deep link: \(value)")
        }
    }

    enum Screen: Hashable {
        case detail(String)
    }
}
