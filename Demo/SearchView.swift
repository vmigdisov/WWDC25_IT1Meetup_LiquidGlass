//
//  SearchView.swift
//  Demo
//
//  Created by Vsevolod Migdisov on 21.09.2025.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText: String = ""
    var searchResult: String {
        searchText.isEmpty ? "No result" : "Searching for: \(searchText)..."
    }
    var body: some View {
        NavigationStack {
            Text(searchResult)
                .frame(maxWidth: .infinity)
                .navigationTitle("Search")
                .searchable(text: $searchText)
        }
    }
}

#Preview {
    SearchView()
}
