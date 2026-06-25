//
//  FeedState.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

struct FeedState: Equatable {
    enum Status: Equatable {
        case idle
        case loading
        case loaded
        case failed(String)
    }
    
    var status: Status = .idle
    var posts: [Post] = []
    var fromCache: Bool = false
}

enum FeedAction: FluxAction {
    case load
    case reloadFromCache
    case loaded([Post], fromCache: Bool)
    case failed(String)
}
