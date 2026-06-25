//
//  Injected.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

@propertyWrapper
struct Injected<Service> {
    private var service: Service?
    
    var wrappedValue: Service {
        mutating get {
            if let service = service { return service }
            guard let resolved = ServiceLocator.shared.resolve(Service.self) else {
                fatalError("Service \(Service.self) is not registered in ServiceLocator")
            }
            service = resolved
            return resolved
        }
        mutating set { service = newValue }
    }
    
    init() {}
}
