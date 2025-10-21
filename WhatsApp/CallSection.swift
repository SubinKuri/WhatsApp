//
//  CallSection.swift
//  WhatsApp
//
//  Created by subin kurian on 26/09/25.
//

import SwiftUI

struct CallSection: View {
    let callData: [CallList] = [
        CallList(id: 1, name: "Moosa🐘", image: "fly", date: "24 September", time: "9:23 pm", image1: "phone.fill", callType: "missed", callcount: 20),
        CallList(id: 2, name: "Adarsh✨💎", image: "timcook", date: "23 September", time: "8:45 pm", image1: "phone.fill", callType: "incoming", callcount: 2),
        CallList(id: 3, name: "Rahul🔥", image: "fly", date: "22 September", time: "7:15 pm", image1: "phone.fill", callType: "outgoing", callcount: 1),
        CallList(id: 4, name: "Nihal🌟", image: "profile4", date: "22 September", time: "6:10 pm", image1: "phone.fill", callType: "missed", callcount: 5),
        CallList(id: 5, name: "Vishnu🌸", image: "Vishnu", date: "21 September", time: "9:55 pm", image1: "phone.fill", callType: "incoming", callcount: 3),
        CallList(id: 6, name: "Jithin🎧", image: "lion", date: "21 September", time: "5:20 pm", image1: "phone.fill", callType: "outgoing", callcount: 1),
        CallList(id: 7, name: "Sneha💖", image: "profile1", date: "20 September", time: "10:00 am", image1: "phone.fill", callType: "incoming", callcount: 4),
        CallList(id: 8, name: "Vishnu 2🚀", image: "fly", date: "20 September", time: "3:42 pm", image1: "phone.fill", callType: "missed", callcount: 7),
        CallList(id: 9, name: "Asif🎯", image: "timcook", date: "19 September", time: "8:28 pm", image1: "phone.fill", callType: "incoming", callcount: 6),
        CallList(id: 10, name: "Meera🌼", image: "photo", date: "19 September", time: "12:04 pm", image1: "phone.fill", callType: "outgoing", callcount: 1)
    ]
    var body: some View {
        ScrollView(showsIndicators: false){
            HStack{
                Text("Recent")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.black)
                    .padding()
                Spacer()
            }
            
            VStack(){
                ForEach(callData) { data in
                    CallListView(call: data)
                }
                
                
            }
            
           
            }
        .overlay(alignment:.bottomTrailing){
            CallPlus()
        }
       
    }
}

#Preview {
    CallSection()
}
