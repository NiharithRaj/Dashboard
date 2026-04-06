//
//  DashboardViewData.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Foundation

typealias DashboardTransaction = DashboardData.Transaction
typealias DashboardOffer = DashboardData.Offer

struct DashboardViewData {
    struct Section<Item>: Identifiable {
        let id = UUID()
        let title: String
        let previewItems: [Item]
        let allItems: [Item]
        let buttonTitle: String?

        var hasContent: Bool { !allItems.isEmpty }
    }
    
    enum DashboardSection: Identifiable {
        case transaction(Section<DashboardTransaction>)
        case offer(Section<DashboardOffer>)
        
        var id: UUID {
            switch self {
            case .transaction(let section): return section.id
            case .offer(let section): return section.id
            }
        }
    }

    let sections: [DashboardSection]
}
