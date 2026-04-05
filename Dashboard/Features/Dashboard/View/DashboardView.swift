//
//  ContentView.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct DashboardView: View {
    @StateObject var viewModel =  DashboardViewModel()
    @StateObject var coordinator = DashboardCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            content
                .task {
                    await viewModel.fetchDashboardDetails()
                }
                .navigationDestination(for: DashboardDestination.self) { destination in
                    coordinator.build(destination: destination)
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                switch viewModel.state {
                case .loading:
                    ProgressView()
                case .loaded(let data):
                    if data.fuel.hasContent {
                        DashboardSection(viewData: data.fuel) {
                            coordinator.navigate(to: .fuelDetails(data.fuel.allItems))
                        }
                    }
                    
                    if data.charging.hasContent {
                        DashboardSection(viewData: data.charging) {
                            coordinator.navigate(to: .chargingDetails(data.charging.allItems))
                        }
                    }
                    
                    if let offer = data.dashboardOffer {
                        OfferSectionView(offer: offer)
                            .onTapGesture {
                                coordinator.navigate(to: .offer(data.offers))
                            }
                    }
                    
                case let .error(message):
                    VStack {
                        Text(message)
                        Button("Retry") {
                            Task { await viewModel.fetchDashboardDetails() }
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
        .navigationTitle("Dashboard")
    }
}

#Preview {
    DashboardView()
}
