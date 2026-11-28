//
//  ExplicitRepresentable.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 28.11.26.
//
import SwiftUI
import UIKit

struct ExplicitRepresentable:
    UIViewControllerRepresentable {

    func makeUIViewController(
        context: Context
    ) -> ExplicitViewController {

        return ExplicitViewController()
    }

    func updateUIViewController(
        _ uiViewController: ExplicitViewController,
        context: Context
    ) {
        
    }
}
