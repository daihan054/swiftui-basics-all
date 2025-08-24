//
//  ModalImageViewer.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - ModalImageViewer

import SwiftUI

struct ModalImageViewer: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Async Image Modal")
                .font(.title)

            asyncImage

            Text("Loaded using AsyncImage")
                .font(.subheadline)
        }
        .padding()
    }
    
    //MARK: - async image
    var asyncImage: some View {
        AsyncImage(url: URL(string: "https://picsum.photos/300")) { phase in
            switch phase {
            case .success(let image):
                image.resizable()
                     .scaledToFit()
                     .frame(height: 200)
            case .failure(_):
                Image(systemName: "xmark.octagon")
            default:
                ProgressView()
            }
        }
    }
}
