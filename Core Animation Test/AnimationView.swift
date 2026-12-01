//
//  AnimationView.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 21.11.26.
//

import SwiftUI
import UIKit

struct AnimationView:
    UIViewControllerRepresentable {

    func makeUIViewController(
        context: Context
    ) -> AnimationViewController {

        return AnimationViewController()
    }

    func updateUIViewController(
        _ uiViewController: AnimationViewController,
        context: Context
    ) {
        
    }
}
