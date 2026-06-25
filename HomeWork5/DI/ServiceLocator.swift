//
//  ServiceLocator.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

final class ServiceLocator {
    static let shared = ServiceLocator()
    
    private var services: [String: AnyObject] = [:]
    
    private init() {}
    
    func register<T>(_ service: T) {
        let key = String(describing: T.self)
        if services[key] == nil {
            services[key] = service as AnyObject
        }
    }
    
    func resolve<T>(_ type: T.Type) -> T? {
        let key = String(describing: type)
        return services[key] as? T
    }
}
