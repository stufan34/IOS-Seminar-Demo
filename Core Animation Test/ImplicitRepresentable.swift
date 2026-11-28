//
//  ImplicitRepresentable.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 28.11.26.
//
import SwiftUI
import UIKit

struct ImplicitRepresentable:
    UIViewControllerRepresentable {

    func makeUIViewController(
        context: Context
    ) -> ImplicitViewController {

        return ImplicitViewController()
    }

    func updateUIViewController(
        _ uiViewController: ImplicitViewController,
        context: Context
    ) {
        
    }
}
