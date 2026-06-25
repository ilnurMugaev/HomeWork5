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
                .tabItem { Label("Пользователи", systemImage: "person.3") }
            
            FeedScreen()
                .tabItem { Label("Лента", systemImage: "newspaper") }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AppStore())
}
