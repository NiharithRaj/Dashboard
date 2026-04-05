//
//  TransactionListView.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct TransactionListView: View {
    let transactions: [DashboardTransaction]
    let title: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        List {
            Section(header: Text(title)) {
                ForEach(transactions) { transaction in
                    TransactionRow(item: transaction, shouldShowDetailView: true)
                        .padding(.horizontal, 16)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("All Activity")
        .navigationBarTitleDisplayMode(.inline)
    }
}
