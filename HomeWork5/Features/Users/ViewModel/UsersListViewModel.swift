//
//  UsersListViewModel.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation
import AppCoreServices

@MainActor
final class UsersListViewModel: ObservableObject {
    enum ViewState: Equatable {
        case idle
        case loading
        case loaded(fromCache: Bool)
        case failed(String)
    }
    
    @Published private(set) var state: ViewState = .idle
    @Published private(set) var cells: [UserCellViewModel] = []
    
    @Injected private var network: NetworkService
    @Injected private var parser: ParsingService
    @Injected private var storage: StorageService
    
    private let cacheKey = "cached.users"
    private let endpoint = URL(string: "https://jsonplaceholder.typicode.com/users")!
    
    func loadFromNetwork() async {
        state = .loading
        do {
            let data = try await network.request(url: endpoint)
            let users = try parser.decode([User].self, from: data)
            try storage.save(users, forKey: cacheKey)
            apply(users, fromCache: false)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
    
    func loadFromCache() {
        state = .loading
        do {
            if let users = try storage.load([User].self, forKey: cacheKey) {
                apply(users, fromCache: true)
            } else {
                state = .failed("Кэш пуст. Сначала выполните загрузку из сети.")
            }
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
    
    private func apply(_ users: [User], fromCache: Bool) {
        cells = users.map(UserCellViewModel.init)
        state = .loaded(fromCache: fromCache)
    }
}
