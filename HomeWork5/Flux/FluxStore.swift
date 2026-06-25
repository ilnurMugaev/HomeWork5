//
//  FluxStore.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Combine

protocol FluxAction {}

@MainActor
protocol FluxStore: ObservableObject {
    associatedtype State
    associatedtype Action: FluxAction
    
    var state: State { get }
    func dispatch(_ action: Action)
}
