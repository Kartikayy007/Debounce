//
//  DataMuseViewModel.swift
//  Debounce
//
//  Created by kartikay on 31/03/26.
//

import Foundation
import Observation
import SwiftUI

@Observable
class CallDatamuseAPI {
    var words: [DatamuseResponse] = []
    
    var loading: Bool = false
    
    func FetchWords(query: String) async {
        defer { loading = false }
        
        guard !query.isEmpty else {
            self.words = []
            return
        }
        
        let urlString = "https://api.datamuse.com/words?sl=\(query)"
        
        guard let url = URL(string: urlString) else {
            return
        }
        
        do {
            loading = true
            
            let (data, _) = try await URLSession.shared.data(from: url)
            let decodeData = try JSONDecoder().decode([DatamuseResponse].self, from: data)
    
            self.words = decodeData.sorted { $0.score > $1.score }
        } catch {
            print(error)
        }
    }
}

