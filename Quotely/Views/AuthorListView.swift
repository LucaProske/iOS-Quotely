//
//  AuthorListView.swift
//  Quotely
//
//  Created by Luca Proske on 13.03.25.
//

import SwiftUI

struct AuthorListView: View {
    @State var authors: [Author] = []
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(authors, id: \.self) { author in
                    NavigationLink(value: author) {
                        Text(author.name)
                    }
                }
            }
            .navigationTitle("Autor:innen")
            .navigationDestination(for: Author.self){
                author in AuthorDetailView(author: author)
            }
            .onAppear{
                Task {
                    try await getAuthorsFromAPI()
                }
            }
        }
    }
    private func getAuthorsFromAPI() async throws {
        let urlString = "https://api.syntax-institut.de/authors?key=9QDgCFfuesiUl6qSYSX9AVTfgk8fvZyx"
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            authors = try JSONDecoder().decode([Author].self, from: data)
        } catch {
            throw HTTPError.fetchFailed
        }
    }
}
#Preview {
        AuthorListView()
}
