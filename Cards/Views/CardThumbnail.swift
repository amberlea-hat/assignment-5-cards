//
//  CardThumbnail.swift
//  Cards
//
//  Created by Amber Hatfield on 9/8/25.
//

import SwiftUI

struct CardThumbnail: View {
    let card: Card
    
    var body: some View {
        Group {
            if let uiImage = UIImage.load(uuidString: card.id.uuidString) {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
        }
        card.backgroundColor
            .cornerRadius(10)
            .shadow(
                color: .shadow,
                radius: 3,
                x: 0.0,
                y: 0.0)
    }
}

#Preview {
    CardThumbnail(card: initialCards[0])
        .frame(
            width: Settings.thumbnailSize.width,
            height: Settings.thumbnailSize.height
        )
}
