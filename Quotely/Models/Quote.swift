//
//  Quote.swift
//  Quotely
//
//  Created by Luca Proske on 11.03.25.
//

import Foundation

struct Quote: Codable, Identifiable, Hashable {
    var id: String
    var text: String
    var author: String
    var category: String
    var language: String
}
