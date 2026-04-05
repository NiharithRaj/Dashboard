//
//  DashboardSection.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct DashboardSection: View {
    let viewData: DashboardViewData.Section
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(viewData.title)
                    .font(Font.headline.bold())
                Spacer()
                if let title = viewData.buttonTitle {
                    Button(title, action: action)
                }
            }

            ForEach(viewData.previewItems) { item in
                TransactionRow(item: item)
            }
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
        .onTapGesture(perform: action)
    }
}
