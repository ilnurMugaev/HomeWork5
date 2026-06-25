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
                .navigationTitle("Пользователи (MVVM)")
                .toolbar {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Button {
                            Task { await viewModel.loadFromNetwork() }
                        } label: {
                            Image(systemName: "arrow.down.circle")
                        }
                        Button {
                            viewModel.loadFromCache()
                        } label: {
                            Image(systemName: "tray.full")
                        }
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
                title: "Не получилось",
                message: message
            )
        case .idle, .loading:
            if viewModel.cells.isEmpty {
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
            return fromCache ? "Из кэша: \(viewModel.cells.count)" : "Из сети: \(viewModel.cells.count)"
        default:
            return "Пользователи"
        }
    }
}

#Preview {
    UsersListView()
}
