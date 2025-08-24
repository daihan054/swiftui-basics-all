//
//  DetailViewModel.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - DetailViewModel

import Foundation

class DetailViewModel: ObservableObject {
    let data: String

    init(data: String) {
        self.data = data
    }
}
