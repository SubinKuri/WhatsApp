//
//  CommunicateView.swift
//  WhatsApp
//
//  Created by subin kurian on 11/10/25.
//

import SwiftUI

struct CommunicateView: View {
    let commnuicate:[Group] = [
        
        Group(
                   id: 1,
                   name: "FairyLand Cinemas NBR 1️⃣",
                   message: "+91 73063 86060 joined from the community",
                   timeordate: "Yesterday",
                   image: "fairyland"
               ),
               Group(
                   id: 2,
                   name: "Masters Tutor Teams",
                   message: "Only community admins can add groups.",
                   timeordate: "29/05/25",
                   image: "photo"
               ),
               Group(
                   id: 3,
                   name: "Team 22 – Danish Nisam",
                   message: "+91 85907 86079: Steyp Meet AI Tools in D...",
                   timeordate: "09/10/25",
                   image: "timcook"
               )
        
    ]
    
    var body: some View {
        ScrollView(.vertical,showsIndicators: false,){
            
            VStack(alignment: .leading, spacing: 10) {
                ForEach(commnuicate) { item in
                    NewCommunicate(communicate: item)
                }
            }
            .padding(.horizontal)
        }
        
    }
}

#Preview {
    CommunicateView()
}
