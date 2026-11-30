//
//  DisplaylinkRepresentable.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 30.11.26.
//
import SwiftUI
import UIKit

struct DisplaylinkRepresentable:
    UIViewControllerRepresentable {

    func makeUIViewController(
        context: Context
    ) -> DisplaylinkViewController {

        return DisplaylinkViewController()
    }

    func updateUIViewController(
        _ uiViewController: DisplaylinkViewController,
        context: Context
    ) {
        
    }
}
