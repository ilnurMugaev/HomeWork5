//
//  Post.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

struct Post: Codable, Identifiable, Equatable {
    let id: Int
    let userId: Int
    let title: String
    let body: String
}
