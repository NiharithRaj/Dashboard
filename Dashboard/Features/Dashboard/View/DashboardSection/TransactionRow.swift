//
//  TransactionRow.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct TransactionRow: View {
    let item: DashboardTransaction
    let isDetailView: Bool
    
    init(item: DashboardTransaction, isDetailView: Bool = false) {
        self.item = item
        self.isDetailView = isDetailView
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: 12) {
                imageIconView
                Text(item.location).font(.subheadline).fontWeight(.medium)
                Spacer()
                Text(item.cost, format: .currency(code: "AUD"))
                    .font(.subheadline).bold()
            }
        }
    }
    
    var imageIconView: some View {
        let isFuelType = item.type == .fuel
        return ZStack {
            Circle()
                .fill((isFuelType ? Color.orange: .green).opacity(0.3))
                .frame(width: 40, height: 40)
            Image(systemName: isFuelType ? "fuelpump.fill" : "bolt.car.fill")
                .foregroundColor((isFuelType ? Color.orange: .green))
                .font(.system(size: 16, weight: .semibold))
        }
    }
}
