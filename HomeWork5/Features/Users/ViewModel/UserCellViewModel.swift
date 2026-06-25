//
//  UserCellViewModel.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 07.06.2026.
//

import Foundation

final class UserCellViewModel: Identifiable {
    let id: Int
    let name: String
    let email: String
    let badge: String
    
    init(user: User) {
        self.id = user.id
        self.name = user.name
        self.email = user.email
        self.badge = "#\(user.id)"
    }
}
