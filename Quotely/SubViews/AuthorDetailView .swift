//
//  AuthorDetailView .swift
//  Quotely
//
//  Created by Luca Proske on 13.03.25.
//

import SwiftUI

struct AuthorDetailView: View {
    @State private var authorsQuotes: [Quote] = []
    let author: Author
    var body: some View {
        List {
            ForEach(authorsQuotes) { author in
                Text(author.text)
            }
        }
        .navigationTitle(author.name)
        .onAppear {
            Task {
                try await loadAuthor(author: author.slug)
            }
        }
    }
    func loadAuthor(author: String) async throws {
        guard let url = URL(string: "https://api.syntax-institut.de/quotes?limit=30&author=\(author)&key=9QDgCFfuesiUl6qSYSX9AVTfgk8fvZyx") else {
            throw HTTPError.invalidURL
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            authorsQuotes = try JSONDecoder().decode([Quote].self, from: data)
        } catch {
            throw HTTPError.fetchFailed
        }
    }
}

#Preview {
    AuthorDetailView(author: Author(id: "1", name: "Albert-Einstein", slug: "albert-einstein"))
}
