//
//  CustomView.swift
//  Demo
//
//  Created by Vsevolod Migdisov on 21.09.2025.
//

import Playgrounds
import SwiftUI
import UIKit

struct CustomView: View {
    @State private var showSheet = false
    @Namespace private var namespace
    
    var body: some View {
        ZStack {
            ScrollView {
                Image("backgroundImage")
            }
            .ignoresSafeArea()
            Text("Tap on me")
                .font(.largeTitle)
                .padding()
                //.matchedTransitionSource(id: "1", in: namespace)
                .glassEffect(.clear.interactive())
                .onTapGesture {
                    showSheet = true
                }
        }
        .sheet(isPresented: $showSheet) {
            Text("🍷")
                //.navigationTransition(.zoom(sourceID: "2", in: namespace))
                .font(.system(size: 128))
                .presentationDetents([.height(200), .medium, .large])
        }
    }
}

#Preview {
    CustomView()
}

#Playground("UIKit") {
    UIViewController().preferredTransition = .zoom { _ in UIView() }
    UIAlertController().popoverPresentationController?.sourceItem = UITabBarItem()
    
    let effectView = UIVisualEffectView()
    let glassEffect = UIGlassEffect()
    UIView().addSubview(effectView)
    UIView.animate {
        effectView.cornerConfiguration = .corners(radius: 8)
        effectView.effect = glassEffect
    }
    effectView.contentView.addSubview(UILabel())
    
    
    let containerEffect = UIGlassContainerEffect()
    let containerView = UIVisualEffectView(effect: containerEffect)
    let view1 = UIVisualEffectView(effect: glassEffect)
    let view2 = UIVisualEffectView(effect: glassEffect)
    containerView.contentView.addSubview(view1)
    containerView.contentView.addSubview(view2)
    containerEffect.spacing = 8
    UIView.animate {}
}
