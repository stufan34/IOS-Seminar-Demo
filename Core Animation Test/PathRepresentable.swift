//
//  PathRepresentable.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 29.11.26.
//
import SwiftUI
import UIKit

struct PathRepresentable:
    UIViewControllerRepresentable {

    func makeUIViewController(
        context: Context
    ) -> PathViewController {

        return PathViewController()
    }

    func updateUIViewController(
        _ uiViewController: PathViewController,
        context: Context
    ) {
        
    }
}
