//
//  Status.swift
//  WhatsApp
//
//  Created by subin kurian on 08/10/25.
//

import SwiftUI

struct Status: View {
    let statusList: [StatusModel] = [
        StatusModel(id: 1, name: "Moosa", image: "fly", hasStatus: false),
        StatusModel(id: 2, name: "Adarsh", image: "timcook", hasStatus: false),
        StatusModel(id: 3, name: "Younuz", image: "fly", hasStatus: false),
        StatusModel(id: 4, name: "Shahid", image: "profile4", hasStatus: false),
        StatusModel(id: 5, name: "Basil", image: "photo", hasStatus: false),
        StatusModel(id: 6, name: "Vishnu", image: "lion", hasStatus: false),
        StatusModel(id: 7, name: "Anas", image: "Vishnu", hasStatus: false),
        StatusModel(id: 8, name: "Ramees", image: "profile1", hasStatus: false)
    ]
    
    
    
    
    
    
    
    
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 14) {
                VStack(spacing: 8) {
                    
                    
                    ZStack(alignment: .bottomTrailing) {
                        Circle()
//                            .stroke(Color.green, lineWidth: 3)
                            .frame(width: 60, height: 60)
                            .overlay(
                                Image("fly")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipShape(Circle())
                            )

                        Circle()
                            .fill(Color.green)
                            .frame(width: 30, height: 30)
                            .overlay(
                                Image(systemName: "plus")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)
                            )
                            .offset(x: 3, y: 3)
                    }
                    .padding(.top, 50)

                    Text("Add Status")
                        .font(.caption)
                        .foregroundColor(.black)
                        .padding(.top, 35)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity)

                }
               
                .frame(width: 120, height: 190)
                .background(Color(.systemGray6))
                .cornerRadius(20)
                ForEach(statusList, id: \.id) { status in
                    StatusSection(status: status)
                }
            }
            .padding(.horizontal)
        }

    }
}
#Preview {
    Status()
}

