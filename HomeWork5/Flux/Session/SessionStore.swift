//
//  SessionStore.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Combine

@MainActor
final class SessionStore: ObservableObject {
    @Published private(set) var refreshCount = 0
    
    func registerRefresh() {
        refreshCount += 1
    }
}
