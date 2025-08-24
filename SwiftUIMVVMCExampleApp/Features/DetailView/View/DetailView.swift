//
//  DetailView.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - DetailView

import SwiftUI

struct DetailView: View {
    @ObservedObject var viewModel: DetailViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text("Detail View")
                .font(.title)

            Text("Passed Data: \(viewModel.data)")
        }
        .padding()
    }
}
