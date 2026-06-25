//
//  StorageService.swift
//  AppCoreServices
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

public final class StorageService {
    private let defaults: UserDefaults
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }
    
    public func save<T: Encodable>(_ value: T, forKey key: String) throws {
        let data = try encoder.encode(value)
        defaults.set(data, forKey: key)
        print("[StorageService] saved value for key \(key)")
    }
    
    public func load<T: Decodable>(_ type: T.Type, forKey key: String) throws -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        print("[StorageService] loaded value for key \(key)")
        return try decoder.decode(type, from: data)
    }
    
    public func remove(forKey key: String) {
        defaults.removeObject(forKey: key)
    }
}
