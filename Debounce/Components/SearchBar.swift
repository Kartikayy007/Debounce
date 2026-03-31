//
//  SearchBar.swift
//  Debounce
//
//  Created by kartikay on 31/03/26.
//

import SwiftUI

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        TextField("search", text: $text)
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 32)
                    .stroke(Color.black)
            )
            .overlay(alignment: .trailing) {
                Image(systemName: "magnifyingglass")
                    .padding()
            }.padding(.horizontal)
    }
}

#Preview {
    SearchBar(text: .constant("text"))
}
