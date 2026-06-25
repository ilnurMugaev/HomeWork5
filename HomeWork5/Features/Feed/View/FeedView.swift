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
                .navigationTitle(L10n.Feed.title)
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
                    .accessibilityLabel(L10n.Action.loadFromNetwork)
                    Button {
                        store.dispatch(.reloadFromCache)
                    } label: {
                        Image(systemName: "tray.full")
                    }
                    .accessibilityLabel(L10n.Action.loadFromCache)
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
                title: L10n.Status.Failed.title,
                message: message
            )
        case .idle, .loading:
            if store.state.posts.isEmpty {
                ProgressView(L10n.Common.loading)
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
            Section(sectionTitle) {
                ForEach(store.state.posts) { post in
                    ListCardView(title: post.title, subtitle: post.body)
                }
            }
        }
    }
    
    private var sectionTitle: String {
        let count = store.state.posts.count
        return store.state.fromCache
            ? L10n.Feed.Section.fromCache(count)
            : L10n.Feed.Section.fromNetwork(count)
    }
    
    private var footer: some View {
        Text(L10n.Feed.Session.refreshCount(session.refreshCount))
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
