//
//  CallListView.swift
//  WhatsApp
//
//  Created by subin kurian on 26/09/25.
//

import SwiftUI

struct CallListView: View {
    let call:CallList
    var body: some View {
        
        HStack{
            Image(call.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .padding()
            VStack(alignment: .leading, spacing: 4) {
                           Text(call.name)
                               .font(.headline)
                               .foregroundColor(.primary)
                +
                Text("(\(call.callcount))")
                    .font(.headline)
                    .foregroundColor(.primary)
                           
                           HStack(spacing: 5) {
                               Image(systemName: "callIcon")
                                   .foregroundColor(.black)
                                   .font(.caption)
                               Image(systemName: "arrow.up.right")
                                   .font(.caption)
                                   .foregroundColor(.green)
                               Text("\(call.date) \(call.time)")
                                   .font(.caption)
                                   .foregroundColor(.gray)
                           }
                       }
            
                       
                       Spacer()
           
                      Image(systemName:"phone")
                          .foregroundColor(.black)
                          .padding(.trailing,5)
            
        }
        .padding(.horizontal,5)
       
    }
}

#Preview {
    CallListView(call: CallList (id: 1, name: "Moosa🐘", image: "photo", date: "24 september", time: "9.23 pm", image1: "1", callType: "1",callcount: 20))
}
