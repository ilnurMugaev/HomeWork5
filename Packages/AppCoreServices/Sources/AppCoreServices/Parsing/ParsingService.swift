//
//  ParsingService.swift
//  AppCoreServices
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

public final class ParsingService {
    private let decoder: JSONDecoder
    
    public init(decoder: JSONDecoder = JSONDecoder()) {
        self.decoder = decoder
    }
    
    public func decode<T: Decodable>(_ type: T.Type, from data: Data) throws -> T {
        print("[ParsingService] decode \(T.self)")
        return try decoder.decode(type, from: data)
    }
}
