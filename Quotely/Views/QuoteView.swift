//
//  QuoteView.swift
//  Quotely
//
//  Created by Luca Proske on 10.03.25.
//

import SwiftUI

struct QuoteView: View {
    let zitat: String = "Von nichts, kommt nichts"
    let autor: String = "Luca Proske"
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: "quote.bubble.fill")
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundStyle(.blue)
            Text(zitat)
                .font(.title)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding()
                .foregroundColor(.primary)
            Text("- \(autor)")
                .font(.headline)
                .foregroundColor(.secondary)
                .padding(.top, 8)
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .edgesIgnoringSafeArea(.all)
    }
}
#Preview {
    QuoteView()
}
