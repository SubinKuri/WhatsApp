//
//  ChannelListView.swift
//  WhatsApp
//
//  Created by Subin Kurian on 08/10/25.
//

import SwiftUI

struct ChannelListView: View {
    
   
    let channellist: [Channels] = [
        Channels(id: 1, name: "Star Sports India", message: "Ravindra Jadeja Supremacy!🔥🔥.....", time: "10:00am", unreadCount: "919", imagename: "photo"),
        
        Channels(id: 2, name: "News18 India", message: "सपने वो नहीं जो नींद में आएं, सपने वो हैं जो सोने न दें।", time: "9:45am", unreadCount: "500+", imagename: "news"),
        
        Channels(id: 3, name: "WhatsApp", message: "Keep smiling, it confuses people.", time: "Yesterday", unreadCount: "66", imagename: "whatsapp")
    ]
    
    
    var body: some View {
//        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(channellist, id: \.id) { channel in
                    ChannelView(channel: channel)
                }
            }
            .padding(.top, 8)
//        }
       
    }
}

#Preview {
    ChannelListView()
}
