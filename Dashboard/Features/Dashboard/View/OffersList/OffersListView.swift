//
//  OffersListView.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct OffersListView: View {
    let offers: [DashboardData.Offer]
    let title: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            ForEach(offers) { offer in
                OfferSectionView(offer: offer)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity)
            }
        }
        .navigationTitle("All Activity")
        .navigationBarTitleDisplayMode(.inline)
    }
}
