//
//  Calls.swift
//  WhatsApp
//
//  Created by subin kurian on 22/09/25.
//

import SwiftUI

struct Calls: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            HStack {
                Text("Calls")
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
            
            
            Text("Favourites")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.black)
                .padding(.horizontal)
            
            
            HStack(spacing: 16) {
                Image(systemName: "heart.fill")
                    .foregroundColor(.white)
                    .font(.system(size: 25, weight: .bold))
                    .padding(10)
                    .background(Color.green)
                    .clipShape(Circle())
                
                Text("Add favourites")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.black)
                
                Spacer()
            }
            .padding(.horizontal)
//            ScrollView(showsIndicators: false){
                
//                Text("Recent")
//                    .font(.system(size: 20, weight: .bold))
//                    .foregroundColor(.black)
//                    .padding()
                
                //            Spacer()
                CallSection()
            }
//        }
    }
}

#Preview {
    Calls()
}
