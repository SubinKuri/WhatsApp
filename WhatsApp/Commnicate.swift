//
//  Commnicate.swift
//  WhatsApp
//
//  Created by subin kurian on 22/09/25.
//

import SwiftUI

struct Commnicate: View {
    var body: some View {
        ScrollView(.vertical,showsIndicators: false){
            VStack(alignment: .leading, spacing: 16) {
                
                
                HStack {
                    Text("Communities")
                        .font(.system(size: 25, weight: .semibold))
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    HStack(spacing: 18) {
                        Image(systemName: "magnifyingglass")
                        Image(systemName: "ellipsis")
                    }
                    .foregroundColor(.black)
                    .fontWeight(.semibold)
                }
                .padding(.horizontal)
                .padding(.top, 8)
                
                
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
                        
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.green)
                            .font(.title)
                            .frame(width: 40, height: 40)
                            .offset(x: -5, y: -5)
                    }
                    
                    Text("New community")
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(.black)
                    
                    Spacer()
                }
                .padding(.horizontal)
                .offset(x: -10)
                
                Divider()
                    .padding(.horizontal)
                
                Spacer()
                
                
                
                CommunicateView()
                
               
            }
        }
    }
}

#Preview {
    Commnicate()
}
