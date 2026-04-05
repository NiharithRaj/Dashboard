//
//  ContentView.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct DashboardView: View {
    @StateObject var viewModel =  DashboardViewModel()

    var body: some View {
        content
            .task {
                await viewModel.fetchDashboardDetails()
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

                        }
                    }
                    
                    if data.charging.hasContent {
                        DashboardSection(viewData: data.charging) {

                        }
                    }

                    if let offer = data.dashboardOffer {
                        OfferSectionView(offer: offer)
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
    }
}

#Preview {
    DashboardView()
}
