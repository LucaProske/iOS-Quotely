//
//  QuoteView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct QuoteView: View {
    @State private var quotes: [Quote] = []
    @State private var currentQuote: Quote?
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: "quote.bubble.fill")
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundStyle(.green)
            if let quote = currentQuote {
                VStack(alignment: .leading) {
                        Text(quote.text)
                            .font(.title2)
                            .fontWeight(.medium)
                            .multilineTextAlignment(.leading)
                            .padding(.bottom, 12)
                            .foregroundColor(.primary)

                        HStack {
                            Spacer()
                            Text("- \(quote.author)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color(.systemGray5))
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                    .background(Color(red: 245/255, green: 245/255, blue: 220/255))
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
                    .padding(.horizontal)
            } else {
                Text("Zitate werden geladen...")
            }
            Spacer()
            Button {
                Task {
                    await  fetchQuote()
                }
            } label: {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text("Neues Zitat laden")
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .font(.headline)
            }
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .edgesIgnoringSafeArea(.all)
        .onAppear {
            Task {
                await fetchQuote()
            }
        }
    }
    private func getQuoteFromAPI() async throws -> Quote? {
        let urlString = "https://api.syntax-institut.de/quotes"
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = try JSONDecoder().decode([Quote].self, from: data)
        return decoder.first
    }
    private func fetchQuote() async {
        Task {
            do {
                currentQuote = try await getQuoteFromAPI()
            } catch let error as HTTPError {
                print(error.message)
            } catch {
                print(error)
            }
        }
    }
}
#Preview {
    QuoteView()
}
