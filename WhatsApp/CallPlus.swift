//
//  CallPlus.swift
//  WhatsApp
//
//  Created by subin kurian on 26/09/25.
//

import SwiftUI

struct CallPlus: View {
    var body: some View {
        VStack{
            Image(systemName: "phone.badge.plus")
                .foregroundColor(.white)
                .font(.system(size: 25, weight: .bold))
                .padding()
                .background(Color.green)
                .cornerRadius(20)
                .frame(width: 90,height: 90)
                .offset(x: -0, y: -90)
                
        }
    }
}

#Preview {
    CallPlus()
}
