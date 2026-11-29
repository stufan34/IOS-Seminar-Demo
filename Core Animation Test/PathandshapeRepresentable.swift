//
//  PathandshapeRepresentable.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 29.11.26.
//

import SwiftUI
import UIKit

struct PathandshapeRepresentable:
    UIViewControllerRepresentable {

    func makeUIViewController(
        context: Context
    ) -> PathandshapeViewController {

        return PathandshapeViewController()
    }

    func updateUIViewController(
        _ uiViewController: PathandshapeViewController,
        context: Context
    ) {
        
    }
}
