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
                case let .loaded(viewData):
                    dashboardSectionsView(viewData: viewData)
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
    
    @ViewBuilder
    private func dashboardSectionsView(viewData: DashboardViewData) -> some View {
        ForEach(viewData.sections) { section in
            switch section {
            case .transaction(let section):
                SectionView(
                    title: section.title,
                    buttonTitle: section.buttonTitle,
                    action: { coordinator.navigate(to: .fuelDetails(section.allItems)) }
                ) {
                    ForEach(section.previewItems) { item in
                        TransactionRow(item: item)
                    }
                }
                
            case .offer(let section):
                if let offer = section.previewItems.first {
                    SectionView(
                        title: section.title,
                        action: { coordinator.navigate(to: .offer(section.allItems)) }
                    ) {
                        OfferSectionView(offer: offer)
                    }
                }
            }
        }
    }
    
    
}

#Preview {
    DashboardView()
}
