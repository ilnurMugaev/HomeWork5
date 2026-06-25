//
//  UsersListView.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import SwiftUI
import UIComponents

struct UsersListView: View {
    @StateObject private var viewModel = UsersListViewModel()
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle(L10n.Users.title)
                .toolbar {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Button {
                            Task { await viewModel.loadFromNetwork() }
                        } label: {
                            Image(systemName: "arrow.down.circle")
                        }
                        .accessibilityLabel(L10n.Action.loadFromNetwork)
                        Button {
                            viewModel.loadFromCache()
                        } label: {
                            Image(systemName: "tray.full")
                        }
                        .accessibilityLabel(L10n.Action.loadFromCache)
                    }
                }
                .task {
                    if viewModel.cells.isEmpty { await viewModel.loadFromNetwork() }
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .failed(let message):
            StatusBannerView(
                systemImage: "exclamationmark.triangle",
                title: L10n.Status.Failed.title,
                message: message
            )
        case .idle, .loading:
            if viewModel.cells.isEmpty {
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
                ForEach(viewModel.cells) { cell in
                    UserRowView(name: cell.name, email: cell.email, badge: cell.badge)
                }
            }
        }
    }
    
    private var sectionTitle: String {
        switch viewModel.state {
        case .loaded(let fromCache):
            let count = viewModel.cells.count
            return fromCache
                ? L10n.Users.Section.fromCache(count)
                : L10n.Users.Section.fromNetwork(count)
        default:
            return L10n.Users.Section.default
        }
    }
}

#Preview {
    UsersListView()
}
