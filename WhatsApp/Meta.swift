//
//  Meta.swift
//  WhatsApp
//
//  Created by subin kurian on 23/09/25.
//

import SwiftUI

struct Meta: View {
    var body: some View {
        VStack{
//            RoundedRectangle(cornerRadius: 20)
//                .fill(Color.gray)
//                .frame(width: 55, height: 55)
//                .overlay(
//
//            )
            Image("meta3")
                .resizable()
                .scaledToFit()
            
//                .foregroundColor(.black)
                .background(Color(.systemGray6))
                .frame(width: 45, height: 45)
                .cornerRadius(10)
                .offset(x: 20, y: -70)
               
            Image(systemName: "plus.bubble")
                .foregroundColor(.white)
                .font(.system(size: 25, weight: .bold))
                .padding()
                .background(Color.green)
                .cornerRadius(20)
                .frame(width: 90,height: 90)
                .offset(x: 20, y: -70)
                
            
            
        }
        
        
//        .padding(.bottom,20)
        
        
       
        
    }
}

#Preview {
    Meta()
}
