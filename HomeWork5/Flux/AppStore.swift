//
//  AppStore.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Combine

@MainActor
final class AppStore: ObservableObject {
    let feed = FeedStore()
    let session = SessionStore()
}
