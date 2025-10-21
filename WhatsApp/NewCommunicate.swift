//
//  NewCommunicate.swift
//  WhatsApp
//
//  Created by subin kurian on 11/10/25.
//

import SwiftUI

struct NewCommunicate: View {
    let communicate: Group
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // 🔹 Header
//                HStack {
//                    Text("Communities")
//                        .font(.system(size: 26, weight: .semibold))
//                        .foregroundColor(.black)
//                    
//                    Spacer()
//                    
//                    HStack(spacing: 20) {
//                        Image(systemName: "magnifyingglass")
//                        Image(systemName: "ellipsis")
//                    }
//                    .foregroundColor(.black)
//                    .fontWeight(.semibold)
//                }
//                .padding(.horizontal)
//                .padding(.top, 10)
                
                // 🆕 New Community Section
                
                
                // 📢 Announcement Row
                HStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.green.opacity(0.15))
                            .frame(width: 45, height: 45)
                        
                        Image(systemName: "megaphone.fill")
                            .foregroundColor(.black)
                            .font(.system(size: 20))
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Announcements")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        
                        Text("+91 86065 11013: `NOW SHOWING`...")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    Text("Yesterday")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                .padding(.vertical, 4)
                
                // 🏠 Community Row
                HStack(spacing: 12) {
                    Image(communicate.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 45, height: 45)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(communicate.name)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        
                        Text(communicate.message)
                            .font(.caption)
                            .foregroundColor(.gray)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    Text(communicate.timeordate)
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                .padding(.vertical, 4)
                
                // 🔸 View All
                HStack(spacing: 10) {
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                        .font(.system(size: 16))
                        .frame(width: 20, height: 20)
                        .offset(x: -10)
                    
                    
                    
                    
                    Text("View all")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                   
                }
                .padding(.leading, 45)

            }
            
            HStack {
                ZStack(alignment: .bottomTrailing) {
                    Image(systemName: "person.3.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                        .foregroundColor(.gray)
                        .background(Color(.systemGray6))
                        .cornerRadius(15)
                        .frame(width: 90, height: 90)
                    
                }
                
                Text("Masters Tutor Teams")
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundColor(.black)
                
                Spacer()
            }
            .padding(.horizontal)
            .offset(x: -10)
            
            
            
//            HStack {
//                ZStack(alignment: .bottomTrailing) {
//                    Image(systemName: "person.3.fill")
//                        .resizable()
//                        .scaledToFit()
//                        .frame(width: 60, height: 60)
//                        .foregroundColor(.gray)
//                        .background(Color(.systemGray6))
//                        .cornerRadius(15)
//                        .frame(width: 90, height: 90)
//                
//                }
//                .offset(x: -0)
//
//                Text("Masters Tutor Teams")
//                    .fontWeight(.medium)
//                    .font(.headline)
//                    
//                    .foregroundColor(.black)
//                    
//                    
//                
//                Spacer()
//                
//            }
        }
    }
}

#Preview {
    NewCommunicate(
        communicate: Group(
            id: 1,
            name: "FairyLand Cinemas NBR 1️⃣",
            message: "+91 73063 86060 joined from the community",
            timeordate: "Yesterday",
            image: "fairyland"
        )
    )
}
