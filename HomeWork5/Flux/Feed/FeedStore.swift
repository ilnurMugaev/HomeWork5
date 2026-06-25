//
//  FeedStore.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation
import AppCoreServices

@MainActor
final class FeedStore: FluxStore {
    @Published private(set) var state = FeedState()
    
    @Injected private var network: NetworkService
    @Injected private var parser: ParsingService
    @Injected private var storage: StorageService
    
    private let cacheKey = "cached.feed.posts"
    private let endpoint = URL(string: "https://jsonplaceholder.typicode.com/posts")!
    private let pageSize = 15
    
    func dispatch(_ action: FeedAction) {
        state = Self.reduce(state, action)
        runEffect(for: action)
    }
    
    private static func reduce(_ state: FeedState, _ action: FeedAction) -> FeedState {
        var newState = state
        switch action {
        case .load, .reloadFromCache:
            newState.status = .loading
        case let .loaded(posts, fromCache):
            newState.posts = posts
            newState.fromCache = fromCache
            newState.status = .loaded
        case let .failed(message):
            newState.status = .failed(message)
        }
        return newState
    }
    
    private func runEffect(for action: FeedAction) {
        switch action {
        case .load:
            Task { await loadFromNetwork() }
        case .reloadFromCache:
            loadFromCache()
        case .loaded, .failed:
            break
        }
    }
    
    private func loadFromNetwork() async {
        do {
            let data = try await network.request(url: endpoint)
            let posts = Array(try parser.decode([Post].self, from: data).prefix(pageSize))
            try storage.save(posts, forKey: cacheKey)
            dispatch(.loaded(posts, fromCache: false))
        } catch {
            dispatch(.failed(error.localizedDescription))
        }
    }
    
    private func loadFromCache() {
        do {
            if let posts = try storage.load([Post].self, forKey: cacheKey) {
                dispatch(.loaded(posts, fromCache: true))
            } else {
                dispatch(.failed("Кэш пуст. Сначала загрузите ленту из сети."))
            }
        } catch {
            dispatch(.failed(error.localizedDescription))
        }
    }
}
