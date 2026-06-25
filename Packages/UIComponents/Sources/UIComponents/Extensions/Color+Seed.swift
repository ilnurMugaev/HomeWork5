//
//  Color+Seed.swift
//  UIComponents
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI

extension Color {
    init(seed: String) {
        let palette: [Color] = [.blue, .purple, .pink, .orange, .green, .teal, .indigo]
        self = palette[abs(seed.hashValue) % palette.count]
    }
}
