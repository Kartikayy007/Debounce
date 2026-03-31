//
//  HomeScreenView.swift
//  Debounce
//
//  Created by kartikay on 31/03/26.
//

import SwiftUI

struct HomeScreen: View {
    @State private var text: String = ""
    
    var body: some View {
        VStack {
            SearchBar(text: $text)
            ResultsListView(searchText: text)
            Spacer()
            
        }
    }
}

#Preview {
    HomeScreen()
}
