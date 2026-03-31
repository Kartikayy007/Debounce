//
//  DatamuseModel.swift
//  Debounce
//
//  Created by kartikay on 31/03/26.
//

import Foundation

struct DatamuseResponse: Codable, Identifiable {
    var id = UUID()
    var word: String
    var score: Int
    
    enum CodingKeys: String, CodingKey {
        case word, score
    }
}
