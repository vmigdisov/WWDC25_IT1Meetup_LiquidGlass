//
//  ControlsView.swift
//  Demo
//
//  Created by Vsevolod Migdisov on 20.09.2025.
//

import Playgrounds
import SwiftUI
import UIKit

struct ControlsView: View {
    @State private var showAlert = false
    @State private var sliderValue = 0.2
    @State private var pickerValue = "iPad"
    @State private var coloredCells: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                HStack {
                    Button(action: {}) {
                        Label("Save", systemImage: "checkmark")
                    }
                    .buttonStyle(.glass)
                    .glassEffect(.regular)
                    Spacer()
                    Button(action: { showAlert = true }) {
                        Label("Delete", systemImage: "xmark")
                    }
                    .buttonStyle(.glassProminent)
                    .tint(.red)
                    .glassEffect(.clear)
                }
                .listRowBackground(coloredCells ? Color.black : Color.white)
                .frame(height: 64)
                
                Slider(value: $sliderValue)
                    .frame(height: 64)
                    .listRowBackground(coloredCells ? Color.red : Color.white)
                
                Picker("Select a Fruit", selection: $pickerValue) {
                    ForEach(["iPhone", "iPad", "AppleWatch"], id: \.self) { fruit in
                        Text(fruit)
                    }
                }
                .pickerStyle(.segmented)
                .frame(height: 64)
                .listRowBackground(coloredCells ? Color.yellow : Color.white)
                
                Toggle(isOn: $coloredCells) {
                    Text("Colored cells:")
                }
                .frame(height: 64)
                .listRowBackground(coloredCells ? Color.blue : Color.white)
                
                ForEach(0..<20) {
                    Text("Generated Item #\($0 + 1)")
                        .listRowBackground(coloredCells ? Color.gray : Color.white)
                }
                
            }
            .foregroundColor(coloredCells ? .white : .black)
            .listRowSpacing(24)
            //.scrollEdgeEffectStyle(.hard, for: .top)
            .navigationTitle("Controls")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("", systemImage: "xmark") {}.tint(.red)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("", systemImage: "checkmark") {}
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("", systemImage: "chevron.down") {}
                }
                //ToolbarSpacer(.flexible, placement: .topBarTrailing)
                ToolbarItem(placement: .topBarTrailing) {
                    Button("", systemImage: "chevron.up") {}
                }
            }
            .alert("Confirmation", isPresented: $showAlert) {
                Button("OK", role: .destructive) {}
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to delete?")
            }
        }
        
    }
}

#Preview {
    ControlsView()
}

#Playground("UIKit") {
    UITabBarController().tabBarMinimizeBehavior = .onScrollUp
    UINavigationItem().rightBarButtonItems = [
        UIBarButtonItem(barButtonSystemItem: .done, target: nil, action: nil),
        .flexibleSpace(),
        UIBarButtonItem(barButtonSystemItem: .save, target: nil, action: nil),
        .fixedSpace(.zero),
        UINavigationItem().searchBarPlacementBarButtonItem
    ]
    UIButton().configuration = .glass()
    UIButton().configuration = .prominentGlass()
    UIButton().configuration = .prominentClearGlass()
}
