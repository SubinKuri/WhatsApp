//
//  ChatListView.swift
//  WhatsApp
//
//  Created by subin kurian on 23/09/25.
//

import SwiftUI

struct ChatListView: View {
    let chatListData: [ChatListMode] = [
        ChatListMode(id: 1, name: "Moosa", image: "fly", message: "What do you wish people in your life knew about you?", time: "10:10 am", unreadCount: 3, avatar: "fly", ispin: false, ticmark: false, isupdate: true),
        ChatListMode(id: 2, name: "Aisha", image: "photo", message: "Are we still meeting tomorrow?", time: "09:45 am", unreadCount: 3, avatar: "cat", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 3, name: "Rahul", image: "lion", message: "Check out this new song!", time: "08:30 am", unreadCount: 1, avatar: "dog", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 4, name: "Sofia", image: "profile1", message: "I’ll send you the notes tonight.", time: "07:55", unreadCount: 0, avatar: "bird", ispin: false, ticmark: false, isupdate: true),
        ChatListMode(id: 5, name: "Kiran", image: "profile4", message: "Can you review my code?", time: "11:20 am", unreadCount: 5, avatar: "sun", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 6, name: "Vishnu", image: "Vishnu", message: "Good night 🌙", time: "23:10", unreadCount: 0, avatar: "moon", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 7, name: "David", image: "fly", message: "Game starts at 7, don’t be late!", time: "18:40", unreadCount: 12, avatar: "car", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 8, name: "Lina", image: "photo", message: "Happy Birthday 🥳", time: "00:05", unreadCount: 0, avatar: "tree", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 9, name: "Amir", image: "profile4", message: "Join the call when free.", time: "14:15", unreadCount: 4, avatar: "music", ispin: false, ticmark: false, isupdate: false),
        ChatListMode(id: 10, name: "Nora", image: "profile1", message: "Let’s plan the weekend trip.", time: "16:50", unreadCount: 9, avatar: "book", ispin: false, ticmark: false, isupdate: false)
        
    ]
    var body: some View {
        VStack(){
            ScrollView(showsIndicators: false){
                VStack(spacing: 25) {
                    ForEach(Array(chatListData.enumerated()), id: \.element.id) { index, data in
                        ChatSection(section: data, index: index)
                    }
                }
            }
        }
        
    }
}

#Preview {
    ChatListView()
}
