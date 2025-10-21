//
//  SuggestedChannelView.swift
//  WhatsApp
//
//  Created by subin kurian on 08/10/25.
//

import SwiftUI

struct SuggestedChannelView: View {
    let suggestion:SuggestedChannel
    var body: some View {
        
        HStack {
            Image(suggestion.imagename)
                .resizable()
                .scaledToFill()
                .frame(width: 45, height: 45)
                .clipShape(Circle())
            
            VStack(alignment: .leading) {
                Text(suggestion.name)
                    .font(.headline)
                Text(suggestion.message)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            
            Text("Follow")
                .foregroundColor(.green)
                .font(.subheadline)
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(Color.green.opacity(0.2))
                .clipShape(Capsule())
        }
        .padding(.horizontal)

        
        
        
        
        
            }
}

#Preview {
    SuggestedChannelView(suggestion:SuggestedChannel(id: 1, name: "Love", imagename: "image1", message: "1.1M followers", followers: "follow"))
}
