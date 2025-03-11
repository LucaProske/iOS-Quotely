//
//  CategoryDetailView.swift
//  Quotely
//
//  Created by Luca Proske on 11.03.25.
//

import SwiftUI

struct CategoryDetailView: View {
    let categorys: String
    var body: some View {
        List {
                VStack(alignment: .leading) {
                    Text("Hier wird das Zitat stehen.")
                        .font(.headline)
                    Text("- Author")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
        }
        .navigationTitle(categorys.capitalized)
    }
}

#Preview {
    CategoryDetailView(categorys: "motivation")
}
