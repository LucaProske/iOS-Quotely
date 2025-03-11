//
//  Quote.swift
//  Quotely
//
//  Created by Luca Proske on 11.03.25.
//

import Foundation

struct Quote: Codable {
    let id: String
    let text: String
    let author: String
    let category: String
    let language: String
}
