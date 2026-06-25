//
//  UserRowView.swift
//  UIComponents
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI

public struct UserRowView: View {
    private let name: String
    private let email: String
    private let badge: String
    
    public init(name: String, email: String, badge: String) {
        self.name = name
        self.email = email
        self.badge = badge
    }
    
    public var body: some View {
        HStack(spacing: 12) {
            AvatarView(name: name)
            VStack(alignment: .leading, spacing: 2) {
                Text(name).font(.body.weight(.semibold))
                Text(email).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Text(badge)
                .font(.caption.weight(.medium).monospacedDigit())
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    List {
        UserRowView(name: "John Appleseed", email: "john@apple.com", badge: "#1")
    }
}
