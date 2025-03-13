//
//  Author.swift
//  Quotely
//
//  Created by Luca Proske on 13.03.25.
//

import Foundation

struct Author: Codable, Identifiable, Hashable {
    var id: String
    var name: String
    var slug: String
}
