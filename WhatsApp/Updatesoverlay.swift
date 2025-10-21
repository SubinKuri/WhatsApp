//
//  Updatesoverlay.swift
//  WhatsApp
//
//  Created by subin kurian on 08/10/25.
//

import SwiftUI

struct Updatesoverlay: View {
    var body: some View {
        
        VStack{
//
           Image(systemName: "pencil")
//                .resizable()
//                .scaledToFit()
            
//                .foregroundColor(.black)
                .frame(width: 50, height: 50)
                .background(Color(.systemGray6))
                
                
                .font(.system(size: 30, weight: .bold))
                .cornerRadius(15)
                .padding()
                .offset(x: 0, y: -100)
               
            Image(systemName: "camera.fill")
                .foregroundColor(.white)
                .font(.system(size: 35, weight: .bold))
                .padding()
                .frame(width: 70,height: 70)
                .background(Color.green)
            
                .cornerRadius(20)
                .offset(x: 0, y: -100)
                
                
            
            
        }
            }
}

#Preview {
    Updatesoverlay()
}
