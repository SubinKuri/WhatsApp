//
//  ChannelView.swift
//  WhatsApp
//
//  Created by subin kurian on 08/10/25.
//

import SwiftUI

struct ChannelView: View {
    let channel: Channels
    var body: some View {
        
        HStack {
            Image(channel.imagename)
                .resizable()
                .scaledToFill()
                .frame(width: 45, height: 45)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.gray.opacity(0.3)))
            
            VStack(alignment: .leading) {
                Text(channel.name)
                    .font(.headline)
                Text(channel.message)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(1)
            }
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text(channel.time)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                if let count = channel.unreadCount {
                    Text(count)
                        .font(.caption2)
                        .padding(6)
                        .background(Color.green.opacity(0.8))
                        .clipShape(Circle())
                        .foregroundColor(.white)
                }
            }
            
        }
        .padding(.horizontal)
        
        
    }
}

#Preview {
    ChannelView(channel:Channels(id: 2, name: "News18 India", message: "सपने वो नहीं जो नींद में आएं, सपने वो हैं जो सोने न दें।", time: "9:45am", unreadCount: "500+", imagename: "news"),

                
                                
//                Channels(id: 3, name: "WhatsApp", message: "Keep smiling, it confuses people.", time: "Yesterday", unreadCount: "66", imagename: "whatsapp")
    )
}
