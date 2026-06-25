//
//  StatusBannerView.swift
//  UIComponents
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI

public struct StatusBannerView: View {
    private let systemImage: String
    private let title: String
    private let message: String?
    
    public init(systemImage: String, title: String, message: String? = nil) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
    }
    
    public var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            Text(title)
                .font(.headline)
            if let message {
                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    StatusBannerView(
        systemImage: "exclamationmark.triangle",
        title: "Не получилось",
        message: "Проверьте подключение к сети."
    )
}
