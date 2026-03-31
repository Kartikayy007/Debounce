//
//  ResultsListView.swift
//  Debounce
//
//  Created by kartikay on 31/03/26.
//

import SwiftUI

struct ResultsListView: View {
    let searchText: String
    @State var response = CallDatamuseAPI()
    
    var body: some View {
        Group {
            if response.loading {
                ProgressView()
            } else {
                List {
                    
                    ForEach(response.words) { items in
                        VStack {
                            Text(items.word)
                        }
                    }
                }
            }
        }.task(id: searchText) {
            if searchText.isEmpty {
                try? await Task.sleep(nanoseconds: 500_000_000)
                await response.FetchWords(query: "")
            } else {
                try? await Task.sleep(nanoseconds: 500_000_000)
                await response.FetchWords(query: searchText)
            }
        }
    }
}

#Preview {
    ResultsListView(searchText: "hi")
}
