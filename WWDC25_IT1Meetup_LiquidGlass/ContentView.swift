//
//  ContentView.swift
//  Demo
//
//  Created by Vsevolod Migdisov on 20.09.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Controls", systemImage: "gamecontroller.circle") {
                ControlsView()
            }
            Tab("Custom", systemImage: "oar.2.crossed.circle") {
                CustomView()
            }
            Tab("Containers", systemImage: "shippingbox") {
                ContainersView()
            }
            Tab(role: .search) {
                SearchView()
            }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
    }
}

#Preview {
    ContentView()
}
