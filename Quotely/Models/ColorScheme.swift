//
//  ColorScheme.swift
//  Quotely
//
//  Created by Luca Proske on 14.03.25.
//

import Foundation

struct ColorScheme: Codable {
    let mode: String
    let colors: [ColorInfo]
}

struct ColorInfo: Codable {
    let hex: Hex
    let rgb: RGB
    let name: ColorName
}

struct Hex: Codable {
    let value: String
    let clean: String
}

struct RGB: Codable {
    let fraction: RGBFraction
    let red: Int
    let green: Int
    let blue: Int

    enum CodingKeys: String, CodingKey {
        case red = "r"
        case green = "g"
        case blue = "b"
        case fraction
    }
}

struct RGBFraction: Codable {
    let red: Double
    let green: Double
    let blue: Double

    enum CodingKeys: String, CodingKey {
        case red = "r"
        case green = "g"
        case blue = "b"
    }
}

struct ColorName: Codable {
    let value: String
    let closestNamedHex: String

    enum CodingKeys: String, CodingKey {
        case closestNamedHex = "closest_named_hex"
        case value
    }
}
