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
        "love",
        "wisdom",
        "success",
        "happiness",
        "courage",
        "friendship",
        "education",
        "future"
    ]
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20){
                    ForEach(categorys, id: \.self) { category in
                        NavigationLink(value: category) {
                            VStack {
                                Text(category)
                                    .padding()
                                    .tint(.white)
                                    .frame(maxWidth: .infinity)
                                    .background(.cyan)
                                    .clipShape(.buttonBorder)
                                    .font(.headline)
                                    .cornerRadius(10)
                            }
                        }
                    }
                    .padding()
                }
                .navigationTitle("Kategorien")
                .navigationDestination(for: String.self) { category in
                    CategoryDetailView(categorys: category)
                }
            }
        }
    }
}

#Preview {
    CategoryView()
}
