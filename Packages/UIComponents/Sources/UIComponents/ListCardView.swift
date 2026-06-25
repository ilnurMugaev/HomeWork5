//
//  ListCardView.swift
//  UIComponents
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI

public struct ListCardView: View {
    private let title: String
    private let subtitle: String
    
    public init(title: String, subtitle: String) {
        self.title = title
        self.subtitle = subtitle
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.body.weight(.semibold))
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(3)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        ListCardView(title: "Заголовок поста", subtitle: "Короткое описание содержимого поста в несколько строк.")
    }
}
