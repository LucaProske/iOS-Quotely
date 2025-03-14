//
//  CategoryView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct CategoryView: View {
    @State private  var categories: [String] = []
    @State private var backgroundColor: Color = .cyan
    
    @Environment(\.self) private var environment
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        NavigationStack {
            ColorPicker("Farbe auswählen", selection: $backgroundColor)
                .padding()
                
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20){
                    ForEach(categories, id: \.self) { category in
                        NavigationLink(value: category) {
                            VStack {
                                Text(category)
                                    .padding()
                                    .tint(.white)
                                    .frame(maxWidth: .infinity)
                                    .background(backgroundColor)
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
                    CategoryDetailView(category: category)
                }
                .onAppear {
                    Task {
                        try await loadCategories()
                    }
                }
            }
        }
    }
    func loadCategories() async throws  {
        guard let url = URL(string: "https://api.syntax-institut.de/categories") else {
            throw HTTPError.invalidURL
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            categories = try JSONDecoder().decode([String].self, from: data)
        } catch {
            throw HTTPError.fetchFailed
        }
    }
}

#Preview {
    CategoryView()
}
