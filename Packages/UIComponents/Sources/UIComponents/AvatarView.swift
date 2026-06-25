//
//  AvatarView.swift
//  UIComponents
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI

public struct AvatarView: View {
    private let name: String
    
    public init(name: String) {
        self.name = name
    }
    
    public var body: some View {
        Text(name.initials.uppercased())
            .font(.subheadline.weight(.bold))
            .foregroundStyle(.white)
            .frame(width: 40, height: 40)
            .background(Color(seed: name))
            .clipShape(Circle())
    }
}

#Preview {
    AvatarView(name: "John Appleseed")
}
