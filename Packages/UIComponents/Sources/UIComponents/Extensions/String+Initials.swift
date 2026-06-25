//
//  String+Initials.swift
//  UIComponents
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

extension String {
    var initials: String {
        split(separator: " ")
            .prefix(2)
            .compactMap { $0.first.map(String.init) }
            .joined()
    }
}
