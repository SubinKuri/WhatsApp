//
//  ChatView.swift
//  WhatsApp
//
//  Created by subin kurian on 12/10/25.
//

import SwiftUI

struct ChatView: View {
    let chat: Message
    @State private var newMessage = ""
    @State private var messages: [Message]
    
    init(chat: Message, messages: [Message]) {
        self.chat = chat
        self._messages = State(initialValue: messages)
    }
//   
    var body: some View {
            VStack {
               
                HStack {
                    Image(systemName: "arrow.backward")
                        .font(.title2)
                    
                    Spacer().frame(width: 10)
                    
                    Image("lion")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                        .overlay(
                                Circle().stroke(Color.gray, lineWidth: 2)
                            )
//                            .shadow(radius: 5)
                    
                    Text("Arun🦁")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    Image(systemName: "video")
                    Image(systemName: "phone")
                    Image(systemName: "ellipsis")
                    
                }
                .padding()
                .background(Color.white)
                
               
                ZStack {
                    Image("profile4")
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea()
                    
                    MessageSection()
                }
                
                
              
                HStack {
                    HStack {
                        // Left icon
                        Image(systemName: "smiley")
                            .foregroundColor(.gray)
                        
                        
                        TextField("Message", text: $newMessage)
                            .padding(10)
                        
                        // Right icons
                        HStack(spacing: 15) {
                            Image(systemName: "paperclip")
                                .foregroundColor(.gray)
                            Image(systemName: "character.circle")
                                .foregroundColor(.gray)
                            Image(systemName: "camera")
                                .foregroundColor(.gray)
                        }
                    }
                    
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color(.systemGray6))
                    .cornerRadius(25)

                    
                    Image(systemName: "mic.fill")
                        .foregroundColor(.white)
                        .font(.title2)
                        .frame(width: 40, height: 40)
                        .background(Color.green)
                        .clipShape(Circle())

//                        .onTapGesture {
//                            sendMessage()
                    
                    
//                        }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(Color.white)
            }
       
            
            
//
        }
    
        
//        func sendMessage() {
//            guard !newMessage.isEmpty else { return }
//            let message = Message(
//                id: messages.count + 1,
//                text: newMessage,
//                isSender: true,
//                time: currentTime(),
//                dateLabel: nil
//            )
//            messages.append(message)
//            newMessage = ""
//        }
//        
//        func currentTime() -> String {
//            let formatter = DateFormatter()
//            formatter.dateFormat = "h:mm a"
//            return formatter.string(from: Date())
//        }
    }
        
        
        
    


#Preview {
    ChatView(
        chat: Message(id: 1, text: "Good Morning", isSender: false, time: "9:05 PM", dateLabel: "yesterday"),
        messages: [
            Message(id: 1, text: "Good Morning", isSender: false, time: "9:05 PM", dateLabel: "yesterday"),
            Message(id: 2, text: "Hey!", isSender: true, time: "9:06 PM", dateLabel: nil)
        ]
    )
}
