//
//  TransactionRow.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct TransactionRow: View {
    let item: DashboardTransaction
    let shouldShowDetailView: Bool
    
    init(item: DashboardTransaction, shouldShowDetailView: Bool = false) {
        self.item = item
        self.shouldShowDetailView = shouldShowDetailView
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
            if shouldShowDetailView {
                detailview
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
    
    var detailview: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Date: \(item.date)")
            if let discount = item.discount {
                Text("Discount: \(discount, format: .currency(code: "AUD"))")
            }
            if let duration = item.duration {
                Text("Duration: \(duration)")
            }
            Text("Unit Amount: \(item.unitAmount)")
        }
        .font(.subheadline)
        .fontWeight(.medium)
        .foregroundStyle(.gray)
        .padding(.leading, 52)
    }
}
