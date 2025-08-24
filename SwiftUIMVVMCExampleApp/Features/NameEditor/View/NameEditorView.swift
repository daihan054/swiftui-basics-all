//
//  NameEditorView.swift
//  SwiftUIMVVMCExampleApp
//
//  Created by Daihan on 8/7/25.
//


// MARK: - NameEditorView
// Demonstrates bi-directional data binding using @Binding

import SwiftUI

struct NameEditorView: View {
    @Binding var name: String

    var body: some View {
        Form {
            Section(header: Text("Edit Name")) {
                TextField("Your name", text: $name)
            }

            Section {
                Text("Current: \(name)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .navigationTitle("Edit Name")
    }
}
