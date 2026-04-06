//
//  DashboardSection.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct SectionView<Content: View>: View {
    let title: String
    let buttonTitle: String?
    let action: () -> Void
    let content: Content

    init(
        title: String,
        buttonTitle: String? = nil,
        action: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.buttonTitle = buttonTitle
        self.action = action
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                    .font(.headline.bold())
                Spacer()
                if let buttonTitle {
                    Button(buttonTitle, action: action)
                }
            }

            content
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
        .onTapGesture(perform: action)
    }
}
