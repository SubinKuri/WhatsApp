//
//  All.swift
//  WhatsApp
//
//  Created by subin kurian on 23/09/25.
//

import SwiftUI

struct All: View {
    var body: some View {
        ScrollView(.horizontal,showsIndicators: false) {
                   HStack(spacing: 12) {
                       
                  
                       Text("All")
                           .font(.subheadline)
                           .padding(.vertical, 6)
                           .padding(.horizontal,14 )
                           .background(Capsule().fill(Color.green.opacity(0.2)))
                           .overlay(Capsule().stroke(Color.white.opacity(0.01), lineWidth: 1))
                           .foregroundColor(.green)
                       
                      
                       Text("Unread 80")
                           .font(.subheadline)
                           .padding(.vertical, 6)
                           .padding(.horizontal, 14)
                           .overlay(Capsule().stroke(Color.gray, lineWidth: 1))
                           .foregroundColor(.gray)
                       
                       Text("Favourites")
                           .font(.subheadline)
                           .padding(.vertical, 6)
                           .padding(.horizontal, 14)
                           .overlay(Capsule().stroke(Color.gray, lineWidth: 1))
                           .foregroundColor(.gray)
                       
                       Text("Groups 46")
                           .font(.subheadline)
                           .padding(.vertical, 6)
                           .padding(.horizontal, 14)
                           .overlay(Capsule().stroke(Color.gray, lineWidth: 1))
                           .foregroundColor(.gray)
                       
                       
                       Image(systemName: "plus")
                           .font(.subheadline)
                           .padding(.vertical, 6)
                           .padding(.horizontal,14)
                           .overlay(Capsule().stroke(Color.gray, lineWidth: 1))
                           .foregroundColor(.gray)
                   }
            
                   .padding(.horizontal)
               }
        
        
    }
}

#Preview {
    All()
}
