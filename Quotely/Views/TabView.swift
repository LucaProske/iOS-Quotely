//
//  TabView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct QuotesTabView: View {
    @State private var selection = "Zitat"
    var body: some View {
        TabView(selection: $selection) {
            Tab("Zitat", systemImage: "quote.bubble.fill", value: "Zitat") {
                QuoteView()
            }
            Tab("Kategorien", systemImage: "rectangle.grid.3x3.fill", value: "Kategorien") {
                CategoryView()
            }
            Tab("Autor:innen", systemImage: "person.crop.artframe", value: "Autor:innen") {
                AuthorListView()
            }
            Tab("Inspiration", systemImage: "wand.and.stars", value: "Inspiration"){
                InspirationView()
            }
        }
    }
}

#Preview {
    QuotesTabView()
}
