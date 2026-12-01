//
//  StoredAndDisplayedOpacityView.swift
//  Core Animation Test
//
//  Created by Siyan Chen on 30.11.26.
//

import SwiftUI

struct StoredAndDisplayedOpacityView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> StoredAndDisplayedOpacityViewController {
        StoredAndDisplayedOpacityViewController()
    }

    func updateUIViewController(
        _ controller: StoredAndDisplayedOpacityViewController,
        context: Context
    ) {}
}

#Preview {
    StoredAndDisplayedOpacityView()
}
