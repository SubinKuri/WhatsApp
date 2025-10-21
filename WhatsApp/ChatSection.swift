//
//  ChatSection.swift
//  WhatsApp
//
//  Created by subin kurian on 23/09/25.
//

import SwiftUI

struct ChatSection: View {
    let section: ChatListMode
    let index: Int?
    var body: some View {
        HStack(alignment: .center, spacing: 12){
            
            ZStack {
                ringview()
                    .frame(width: 58, height: 58)
                Image(section.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(section.name)
                    .font(.subheadline)
                    .fontWeight(.bold)
                
                HStack(spacing: 5) {
                    if (index ?? 0) == 3 || (index ?? 0) == 5 {
                        Image(systemName: "checkmark")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 12, height: 12)
                            .foregroundColor(.gray)
                    }

                    Text(section.message)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }

            
            Spacer()
            
            VStack(alignment:.trailing){
                Text(section.time)
                    .font(Font.caption.weight(.light))
                    .foregroundColor(section.unreadCount > 0 ? .green : .secondary)
                    .monospacedDigit()
                
                HStack(spacing: 5) {
                    if section.unreadCount > 0 {
                        Text("\(section.unreadCount)")
                            .font(.caption2.weight(.bold))
                            .foregroundColor(.white)
                            .padding(6)
                            .background(Color.green)
                            .clipShape(Circle())
                    }
                    if section.ispin {
                        Image(systemName: "pin")
                            .imageScale(.small)
                            .foregroundColor(.secondary)
                    }
                }
                
            }
        }
        //        .padding()
        .padding(.horizontal, 8)
    }
    @ViewBuilder
      public func ringview() -> some View {
          if section.isupdate {
              Circle().stroke(.green, lineWidth: 3)
          } else{
              Circle().stroke(.gray, lineWidth: 2)
          
                        }
      }
}
    

#Preview {
    ChatSection(section: ChatListMode(id: 1, name: "Moosa", image: "fly", message: "What do you wish people in your life knew about you?" , time: "10:10", unreadCount: 70, avatar: "fly", ispin: false, ticmark: false, isupdate: false), index: 3)
}
