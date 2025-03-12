//
//  QuoteView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct QuoteView: View {
    @State private var quotes: [Quote] = [
        Quote(id: UUID().uuidString, text: "Der beste Weg, die Zukunft vorauszusagen, ist, sie zu gestalten.", author: "Alan Kay", category: "future", language: "de"),
        Quote(id: UUID().uuidString, text: "Erfolg ist nicht endgültig, Misserfolg ist nicht fatal: Was zählt, ist der Mut, weiterzumachen.", author: "Winston Churchill", category: "success", language: "de"),
        Quote(id: UUID().uuidString, text: "Liebe ist nicht das, was man erwartet zu bekommen, sondern das, was man bereit ist zu geben.", author: "Katharine Hepburn", category: "love", language: "de"),
        Quote(id: UUID().uuidString, text: "Die größte Ehre, die man einem Menschen antun kann, ist die, dass man zu ihm Vertrauen hat.", author: "Matthias Claudius", category: "friendship", language: "de"),
        Quote(id: UUID().uuidString, text: "Bildung ist die mächtigste Waffe, die man verwenden kann, um die Welt zu verändern.", author: "Nelson Mandela", category: "education", language: "de"),
        Quote(id: UUID().uuidString, text: "Sei du selbst die Veränderung, die du dir wünschst für diese Welt.", author: "Mahatma Gandhi", category: "motivation", language: "de"),
        Quote(id: UUID().uuidString, text: "Das Leben ist das, was passiert, während du beschäftigt bist, andere Pläne zu machen.", author: "John Lennon", category: "life", language: "de"),
        Quote(id: UUID().uuidString, text: "Weisheit ist nicht das Ergebnis von Bildung, sondern des lebenslangen Versuchs, sie zu erwerben.", author: "Albert Einstein", category: "wisdom", language: "de"),
        Quote(id: UUID().uuidString, text: "Glück ist, wenn das, was du denkst, was du sagst und was du tust, in Harmonie sind.", author: "Mahatma Gandhi", category: "happiness", language: "de"),
        Quote(id: UUID().uuidString, text: "Mut ist Widerstand gegen Angst, Meisterung von Angst – nicht Abwesenheit von Angst.", author: "Mark Twain", category: "courage", language: "de"),
        Quote(id: UUID().uuidString, text: "The future belongs to those who believe in the beauty of their dreams.", author: "Eleanor Roosevelt", category: "future", language: "en"),
        Quote(id: UUID().uuidString, text: "Success is walking from failure to failure with no loss of enthusiasm.", author: "Winston Churchill", category: "success", language: "en"),
        Quote(id: UUID().uuidString, text: "Love is composed of a single soul inhabiting two bodies.", author: "Aristotle", category: "love", language: "en"),
        Quote(id: UUID().uuidString, text: "A friend is one that knows you as you are, understands where you have been, accepts what you have become, and still, gently allows you to grow.", author: "William Shakespeare", category: "friendship", language: "en"),
        Quote(id: UUID().uuidString, text: "Education is the passport to the future, for tomorrow belongs to those who prepare for it today.", author: "Malcolm X", category: "education", language: "en"),
        Quote(id: UUID().uuidString, text: "Motivation is what gets you started. Habit is what keeps you going.", author: "Jim Rohn", category: "motivation", language: "en"),
        Quote(id: UUID().uuidString, text: "Life is really simple, but we insist on making it complicated.", author: "Confucius", category: "life", language: "en"),
        Quote(id: UUID().uuidString, text: "Wisdom is knowing I am nothing, Love is knowing I am everything, and between the two my life moves.", author: "Nisargadatta Maharaj", category: "wisdom", language: "en"),
        Quote(id: UUID().uuidString, text: "Happiness is not something readymade. It comes from your own actions.", author: "Dalai Lama", category: "happiness", language: "en"),
        Quote(id: UUID().uuidString, text: "Courage is going from failure to failure without losing enthusiasm.", author: "Winston Churchill", category: "courage", language: "en")
    ]
    @State private var currentQuote: Quote?
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: "quote.bubble.fill")
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundStyle(.gray)
            if let quote = currentQuote {
                Text(quote.text)
                    .font(.title)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(.primary)
                Text("- \(quote.author)")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
            } else {
                Text("Zitate werden geladen...")
            }
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .edgesIgnoringSafeArea(.all)
        .onAppear{
            selectRandomQuote()
        }
        .onAppear{
            fetchQuote()
        }
    }
    private func selectRandomQuote() {
        self.currentQuote = quotes.randomElement()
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
    private func fetchQuote() {
        Task {
            do {
                let quote = try await getQuoteFromAPI()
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
