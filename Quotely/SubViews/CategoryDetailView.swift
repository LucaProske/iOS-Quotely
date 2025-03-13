//
//  CategoryDetailView.swift
//  Quotely
//
//  Created by Luca Proske on 11.03.25.
//

import SwiftUI

struct CategoryDetailView: View {
    let category: String
    @State private var quotes: [Quote] = []
    
    var body: some View {
        List {
            LazyVStack {
                ForEach(quotes) { quote in
                    VStack(alignment: .leading) {
                        Text(quote.text)
                            .font(.body)
                            .padding(.bottom, 5)
                        Text("- \(quote.author)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)
                }
            }
        }
        .navigationTitle(category)
        .onAppear {
            Task {
                try await loadQuotes(category: category)
            }
        }
    }
    func loadQuotes(category: String) async throws {
        guard let url = URL(string: "https://api.syntax-institut.de/quotes?limit=30&category=\(category)&languag=EN") else {
            throw HTTPError.invalidURL
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            quotes = try JSONDecoder().decode([Quote].self, from: data)
        } catch {
            throw HTTPError.fetchFailed
        }
    }
}

#Preview {
    CategoryDetailView(category: "motivation")
}
