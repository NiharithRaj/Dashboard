//
//  DashboardDestination.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI
import Combine

enum DashboardDestination: Hashable {
    case fuelDetails([DashboardTransaction])
    case chargingDetails([DashboardTransaction])
    case offer([DashboardData.Offer])
}

final class DashboardCoordinator: ObservableObject {
    @Published var path = NavigationPath()

    func navigate(to destination: DashboardDestination) {
        path.append(destination)
    }

    @ViewBuilder
    func build(destination: DashboardDestination) -> some View {
        switch destination {
        case .fuelDetails(let transactions):
            TransactionListView(transactions: transactions, title: "Fuel History")
        case .chargingDetails(let transactions):
            TransactionListView(transactions: transactions, title: "Charging Sessions")
        case .offer(let offers):
            OffersListView(offers: offers, title: "Offers")
        }
    }
}
