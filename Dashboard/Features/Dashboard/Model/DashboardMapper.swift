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
        
        return DashboardViewData(sections: [
            .transaction(
                .init(
                    title: "Fuel Transactions",
                    previewItems: Array(fuel.prefix(2)),
                    allItems: fuel,
                    buttonTitle: "See All"
                )
            ),
            .transaction(
                .init(
                    title: "Charging Sessions",
                    previewItems: Array(charging.prefix(1)),
                    allItems: charging,
                    buttonTitle: nil
                )
            ),
            .offer(
                .init(title: "App exclusive offer",
                      previewItems: Array(data.offers.prefix(1)),
                      allItems: data.offers,
                      buttonTitle: nil)
            )
        ])
    }
}
