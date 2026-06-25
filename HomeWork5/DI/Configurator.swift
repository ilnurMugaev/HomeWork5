//
//  Configurator.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation
import AppCoreServices

final class Configurator {
    static let shared = Configurator()
    
    private init() {}
    
    func setup() {
        registerCoreServices()
    }
    
    private func registerCoreServices() {
        ServiceLocator.shared.register(NetworkService())
        ServiceLocator.shared.register(ParsingService())
        ServiceLocator.shared.register(StorageService())
    }
}
