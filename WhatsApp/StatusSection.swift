//
//  StatusSection.swift
//  WhatsApp
//
//  Created by subin kurian on 07/10/25.
//

import SwiftUI

struct StatusSection: View {
    let status: StatusModel
    
    var body: some View {
        ZStack(alignment: .top) {
           
            Image(status.image)
                .resizable()
                .scaledToFill()
                .frame(width: 130, height: 180)
                .clipped()
                .cornerRadius(20)

            VStack {
                ZStack(alignment: .bottomTrailing) {
                    Circle()
                        .stroke(
                            !status.hasStatus ? Color.green : Color.gray.opacity(0.3),
                            lineWidth: 3
                        )
                        .frame(width: 65, height: 65)
                        .overlay(
                            Image(status.image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                        )
                        .offset(x: -20, y: -50)
                }
                .padding(.top, 50)

                Text(status.name)
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(.top, 35)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
            }
        }
        .frame(width: 120, height: 190)
        .cornerRadius(20)
        .clipped()

//        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 0)
    }
}

#Preview {
    StatusSection(
        status: StatusModel(
            id: 1,
            name: "Add Status",
            image: "fly",
            hasStatus: false
        )
    )
}
