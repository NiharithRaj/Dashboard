//
//  DashboardMapper.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import Foundation

struct DashboardMapper {
    static func map(_ data: DashboardData) -> DashboardViewData {
        let fuel = data.transactions.filter { $0.type == .fuel }
        let charging = data.transactions.filter { $0.type == .electric }

        return DashboardViewData(
            fuel: .init(
                title: "Fuel Transactions",
                previewItems: Array(fuel.prefix(2)),
                allItems: fuel,
                buttonTitle: "See All"
            ),
            charging: .init(
                title: "Charging Sessions",
                previewItems: Array(charging.prefix(1)),
                allItems: charging,
                buttonTitle: nil
            ),
            offers: data.offers
        )
    }
}
