//
//  NetworkService.swift
//  AppCoreServices
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

public final class NetworkService {
    private let session: URLSession
    
    public init(session: URLSession = .shared) {
        self.session = session
    }
    
    public func request(url: URL) async throws -> Data {
        print("[NetworkService] GET \(url.absoluteString)")
        let (data, _) = try await session.data(from: url)
        return data
    }
}
