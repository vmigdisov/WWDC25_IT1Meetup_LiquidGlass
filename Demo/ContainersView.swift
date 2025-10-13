//
//  ContainersView.swift
//  Demo
//
//  Created by Vsevolod Migdisov on 22.09.2025.
//

import SwiftUI

struct ContainersView: View {
    @Namespace private var namespace
    @State private var isSplited: Bool = true
    @State private var isExpanded: Bool = false
    private var suns = ["sun.min", "sun.max", "sun.max.fill"]
    
    var body: some View {
        ZStack {
            VStack {
                Spacer()
                GlassEffectContainer(spacing: 24) {
                    HStack(spacing: 24) {
                        Text(isSplited ? "hello" : "Hello, world!")
                            .padding()
                            .glassEffect(.clear)
                            .glassEffectID("1", in: namespace)
                        if isSplited {
                            Text("world")
                                .padding()
                                .glassEffect(.clear)
                                .glassEffectID("1", in: namespace)
                        }
                    }
                }
                .padding()
                Button(isSplited ? "Merge" : "Split") {
                    withAnimation { isSplited.toggle() }
                }
                .buttonStyle(.glass)
                Spacer()
            }
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    GlassEffectContainer {
                        VStack {
                            if isExpanded {
                                ForEach(suns, id: \.self) { name in
                                    makeImage(named: name)
                                }
                            }
                            makeImage(named: isExpanded ? "xmark" : "circle")
                                //.contentTransition(.symbolEffect)
                                .onTapGesture {
                                    withAnimation { isExpanded.toggle() }
                                }
                        }
                        .padding()
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .foregroundColor(.white)
        .background(Color.black)
    }
    
    private func makeImage(named name: String) -> some View {
        Image(systemName: name)
            .padding()
            .font(.largeTitle)
            .glassEffect(.clear.interactive())
            .glassEffectID(name, in: namespace)
    }
}

#Preview {
    ContainersView()
}

