//
//  SuggestedCuteee.swift
//  WhatsApp
//
//  Created by subin kurian on 08/10/25.
//

import SwiftUI

struct SuggestedCuteee: View {
    let cutee:[SuggestedChannel]=[
        SuggestedChannel(id: 1, name: "Love", imagename: "image1", message: "1.1M followers", followers: "Follow"),
                SuggestedChannel(id: 2, name: "Puja Love 🌹", imagename: "photo", message: "120K followers", followers: "Follow"),
                SuggestedChannel(id: 3, name: "Tanya Love", imagename: "fly", message: "850K followers", followers: "Follow"),
                SuggestedChannel(id: 4, name: "Priya Shill", imagename: "profile1", message: "2.2M followers", followers: "Follow"),
                SuggestedChannel(id: 5, name: "Motivation Hub", imagename: "profile4", message: "980K followers", followers: "Follow")

        
    ]
    
    
    
    var body: some View {
//        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(cutee) { item in
                    SuggestedChannelView(suggestion: item)
                }
            }
            
            
//        }
    }
}

#Preview {
    SuggestedCuteee()
}
