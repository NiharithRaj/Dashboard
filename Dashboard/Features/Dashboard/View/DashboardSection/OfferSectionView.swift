//
//  OfferViewComponent.swift
//  Dashboard
//
//  Created by Raj on 5/4/2026.
//

import SwiftUI

struct OfferSectionView: View {
    let offer: DashboardOffer

    var body: some View {
        HStack {
            Image(systemName: offer.image)
                .frame(width: 40, height: 40)
                .foregroundStyle(Color.blue)

            VStack(alignment: .leading) {
                Text(offer.title)
                Text(offer.description)
            }
            Spacer()
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    OfferSectionView(offer: .init(id: "1",
                                  title: "Fresh Coffee",
                                  description: "Free with any 30L purchase",
                                  image: "birthday.cake"))
}
