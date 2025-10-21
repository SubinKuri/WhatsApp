//
//  MessageSection.swift
//  WhatsApp
//
//  Created by subin kurian on 12/10/25.
//

import SwiftUI

struct MessageSection: View {
    let mess:[Message] = [
        
        Message(id: 1, text: "Good Morning ☀️", isSender: false, time: "9:05 AM", dateLabel: "Yesterday"),
            Message(id: 2, text: "Hey 👋", isSender: true, time: "9:06 AM", dateLabel: "Yesterday"),
            Message(id: 3, text: "How are you?", isSender: false, time: "9:10 AM", dateLabel: "Yesterday"),
            Message(id: 4, text: "I’m good 👍", isSender: true, time: "9:12 AM", dateLabel: "Yesterday"),
        Message(id: 5, text: "Hey 👋", isSender: false, time: "9:06 AM", dateLabel: "Yesterday"),
        Message(id: 6, text: "How are you?", isSender: false, time: "9:10 AM", dateLabel: "Yesterday"),
        Message(id: 7, text: "I’m good 👍", isSender: true, time: "9:12 AM", dateLabel: "Yesterday"),
        Message(id: 8, text: "Hey 👋", isSender: true, time: "9:06 AM", dateLabel: "Yesterday"),
        Message(id: 9, text: "How are you?", isSender: false, time: "9:10 AM", dateLabel: "Yesterday"),
        Message(id: 10, text: "I’m good 👍", isSender: true, time: "9:12 AM", dateLabel: "Yesterday"),
        Message(id: 11, text: "How are you?", isSender: false, time: "9:10 AM", dateLabel: "Yesterday"),
        Message(id: 12, text: "I’m good 👍", isSender: true, time: "9:12 AM", dateLabel: "Yesterday")
    
    
        
        
        
        
    ]
    var body: some View {
        
        ScrollView(showsIndicators: false) {
                    VStack(spacing: 10) {
                        ForEach(mess, id: \.id) { message in
                            HStack {
                                if message.isSender { Spacer() }
                                
                                VStack(alignment: message.isSender ? .trailing : .leading, spacing: 4) {
                                    ZStack(alignment: .bottomTrailing) {
                                        // Message bubble
                                        Text(message.text)
                                            .padding(.all, 15)
                                            .padding(.trailing, message.isSender ? 40 : 10)
                                            .background(message.isSender ? Color(red: 220/255, green: 248/255, blue: 198/255) : Color.white)
                                            .foregroundColor(.black)
                                            .cornerRadius(15)

                                        
                                        // Time + checkmark (inside the bubble)
                                        HStack(spacing: 3) {
                                            Text(message.time)
                                                .font(.caption2)
                                                .foregroundColor(message.isSender ? .gray : .gray)
                                            
                                            
//                                            if message.isSender {
//                                                Image(systemName: "checkmark.double")
//                                                    .resizable()
//                                                    .scaledToFit()
//                                                    .frame(width: 12, height: 12)
//                                                    .foregroundColor(.white.opacity(0.8))
//                                            }
                                        }
                                        .padding(.trailing, 8)
                                        .padding(.bottom, 4)
                                    }
                                }
                                .frame(maxWidth: 350, alignment: message.isSender ? .trailing : .leading)
                            }
                        }
                    }
                    .padding()
                }
        
    }
}

#Preview {
    MessageSection()
}
