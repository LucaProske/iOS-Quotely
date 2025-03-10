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
        "life"
    ]
    var body: some View {
        Grid{
            GridRow {
                ForEach(categorys, id: \.self) { category in
                    Text(category)
                        .padding()
                        .frame(width: 100, height: 100)
                        .background(.gray)
                        .clipShape(.buttonBorder)
                        .font(.headline)
                }
            }
        }
    }
}


#Preview {
    CategoryView()
}
