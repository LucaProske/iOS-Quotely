//
//  CategoryView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct CategoryView: View {
    let categorys = [
        "motivation",
        "life",
        "love"
    ]
    var body: some View {
        NavigationStack {
            Grid{
                GridRow {
                    ForEach(categorys, id: \.self) { category in
                        NavigationLink(value: category) {
                            Text(category)
                                .tint(.white)
                                .padding()
                                .frame(width: 100, height: 100)
                                .background(.cyan)
                                .clipShape(.buttonBorder)
                                .font(.headline)
                        }
                    }
                }
                .padding()
                Spacer()
            }
            .navigationTitle("Kategorien")
            .navigationDestination(for: String.self) { category in
                CategoryDetailView(categorys: category)
            }
        }
    }
}


#Preview {
    CategoryView()
}
