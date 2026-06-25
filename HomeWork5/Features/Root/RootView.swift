//
//  RootView.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            UsersListView()
                .tabItem { Label(L10n.Tab.users, systemImage: "person.3") }
            
            FeedScreen()
                .tabItem { Label(L10n.Tab.feed, systemImage: "newspaper") }
            
            FormatsView()
                .tabItem { Label(L10n.Tab.formats, systemImage: "globe") }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AppStore())
}
