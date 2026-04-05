//
//  DashboardData.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Foundation

struct DashboardData: Decodable {
    let transactions: [Transaction]
    let offers: [Offer]
    
    enum TransactionType: String, Decodable {
        case fuel
        case electric
    }
    
    struct Transaction: Decodable, Identifiable, Hashable {
        let id: String
        let location: String
        let date: String
        let cost: Decimal
        let discount: Decimal?
        let duration: String?
        let unitAmount: String
        let type: TransactionType
    }
    
    struct Offer: Decodable, Identifiable, Hashable {
        let id: String
        let title: String
        let description: String
        let image: String
    }
}
