//
//  Updates.swift
//  WhatsApp
//
//  Created by subin kurian on 22/09/25.
//

import SwiftUI

struct Updates: View {
    var body: some View {
    
        ScrollView(.vertical,showsIndicators:false) {
            VStack(alignment: .leading, spacing: 16) {
                
                HStack {
                    Text("Upadates")
                        .font(.system(size: 25, weight: .bold))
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
                
                
                
                
                Text("Status")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.horizontal)
                
                Status()
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Channels")
                            .font(.system(size: 25, weight: .bold))
                            .foregroundColor(.black)
                            .font(.headline)
                        
                        Spacer()
                        Button("Explore") {}
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color(.systemGray6))
                            .cornerRadius(15)
                            .foregroundColor(.black)
                    }
                    
                    
                    
                    
                    .padding(.horizontal)
                    
                    
                    ChannelListView()
                    
                    
                    Text("Find channels to follow")
                        .font(.system(size: 15,))
                        .font(.caption2)
                        .padding(.horizontal)
                        .padding(.top)
                    
                    
                    
                    Spacer()
                    
                    
                    SuggestedCuteee()
                    
                       
                    
                    
                    
                    
                    
                    Text("Explore More")
                        .font(.subheadline)
                       
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color(.systemGray6))
                        .cornerRadius(15)
                        .foregroundColor(.green)
                }
                .overlay(alignment:.bottomTrailing){
                    Updatesoverlay()
                }
                
                
                
                
                
                
                
            }
            
        }
       
    }
}

#Preview {
    Updates()
}
