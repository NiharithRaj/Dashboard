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
        EmptyView()
    }
}
