//
//  CategoryView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct CategoryView: View {
    @State private  var categories: [String] = []
    @State private var selectedCategory: Quote?
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20){
                    ForEach(categories, id: \.self) { category in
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
    private func getCategoriesFromAPI() async throws -> Quote? {
        let urlString = "https://api.syntax-institut.de/categories"
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = try JSONDecoder().decode([Quote].self, from: data)
        return decoder.first
    }
}

#Preview {
    CategoryView()
}
