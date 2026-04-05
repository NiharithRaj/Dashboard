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
    struct Section {
        let title: String
        let previewItems: [DashboardTransaction]
        let allItems: [DashboardTransaction]
        let buttonTitle: String?

        var hasContent: Bool { !allItems.isEmpty }
    }

    let fuel: Section
    let charging: Section
    let offers: [DashboardOffer]
    let dashboardOffer: DashboardOffer?
    
    init(fuel: Section, charging: Section, offers: [DashboardOffer]) {
        self.fuel = fuel
        self.charging = charging
        self.offers = offers
        dashboardOffer = offers.first
    }
}
