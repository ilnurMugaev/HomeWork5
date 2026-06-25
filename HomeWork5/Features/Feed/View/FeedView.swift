//
//  FeedView.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI
import UIComponents

struct FeedScreen: View {
    @EnvironmentObject private var appStore: AppStore
    
    var body: some View {
        NavigationStack {
            FeedView(store: appStore.feed, session: appStore.session)
                .navigationTitle("Лента (Flux)")
        }
    }
}

struct FeedView: View {
    @ObservedObject var store: FeedStore
    @ObservedObject var session: SessionStore
    
    var body: some View {
        content
            .safeAreaInset(edge: .bottom) { footer }
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button {
                        reload()
                    } label: {
                        Image(systemName: "arrow.down.circle")
                    }
                    Button {
                        store.dispatch(.reloadFromCache)
                    } label: {
                        Image(systemName: "tray.full")
                    }
                }
            }
            .task {
                if store.state.posts.isEmpty { reload() }
            }
    }
    
    @ViewBuilder
    private var content: some View {
        switch store.state.status {
        case .failed(let message):
            StatusBannerView(
                systemImage: "exclamationmark.triangle",
                title: "Не получилось",
                message: message
            )
        case .idle, .loading:
            if store.state.posts.isEmpty {
                ProgressView("Загрузка...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                list
            }
        case .loaded:
            list
        }
    }
    
    private var list: some View {
        List {
            Section(store.state.fromCache ? "Из кэша: \(store.state.posts.count)" : "Из сети: \(store.state.posts.count)") {
                ForEach(store.state.posts) { post in
                    ListCardView(title: post.title, subtitle: post.body)
                }
            }
        }
    }
    
    private var footer: some View {
        Text("Обновлений за сессию: \(session.refreshCount)")
            .font(.caption)
            .foregroundStyle(.secondary)
            .padding(8)
            .frame(maxWidth: .infinity)
            .background(.bar)
    }
    
    private func reload() {
        store.dispatch(.load)
        session.registerRefresh()
    }
}

#Preview {
    FeedScreen()
        .environmentObject(AppStore())
}
