//
//  ContentView.swift
//  WhatsApp
//
//  Created by subin kurian on 17/09/25.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @State private var tab = 0
//    @State private var unreadCount: Int = 80
    @State private var selectedTab = 0
        let icons: [String] = ["chat", "Updates", "commnity","phone"]
        let name: [String] = ["Chats", "Updates", "Communicates","Calls"]
    var body: some View {
        
        
        ZStack(alignment: .bottom) {
            // MARK: - Main Content
            switch selectedTab {
            case 0:
                // Provide required parameters for Chats view
                Chats()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
            case 1:
                Updates()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
            case 2:
                Commnicate()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
            default:
                Calls()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
            }

                         // MARK: - Custom Tab Bar
                         HStack {
                             ForEach(0..<icons.count, id: \.self) { index in
//                                 Spacer()
                                 Button(action: {
                                     withAnimation(.spring()) {
                                         selectedTab = index
                                     }
                                 }, label: {
                                     VStack {
                                         Image(icons[index])
                                             .resizable()
                                             .scaledToFit()
                                             .frame(width: 65, height: 30)
                                             .background {
                                                 if selectedTab == index {
                                                     Capsule()
                                                         .fill(Color.green.opacity(0.2))
                                                 }
                                             }

                                         Text(name[index])
                                             .font(.system(size: 10))
                                             .frame(width: 75, height: 20)
                                             .foregroundColor(selectedTab == index ? .black : .gray)
                                     }
                                 })
                                 Spacer()
                                     .padding(.top,10)
                             }
                         }
                         .padding(.vertical, 20)
                         .padding(.horizontal, 20)
                         .background(.white)
        //                 .cornerRadius(20)
        //                 .padding(.horizontal, )
                         
                     }
                     .ignoresSafeArea(edges: .bottom)
        
        
        
        
//        TabView(selection:$tab){
//            Chats()
//            
//                .tabItem{
//                    Text("Chat")
//                    Image(systemName: tab == 0 ? "text.bubble.fill" : "updates")
//                        .renderingMode(.template)
//                   
//                    
//                }
//                
              
//                
////                .tint(Color.accentColor)
//                .tag(0)
//                
//            Updates()
//                .tabItem{
//                    Text("Updates")
//                    Image(systemName: tab == 0 ? "bubble.circle" : "updates")
//                        .renderingMode(.template)
//                    
//                }
//                .tag(1)
//            Commnicate()
//                .tabItem{
//                    Text("Commnicates")
//                    Image(systemName: tab == 0 ? "person.3.fill" : "commnicate")
//                        .renderingMode(.template)
//                }
//                . tag(2)
//            Calls()
//                .tabItem{
//                    Text("Calls")
//                    Image(systemName: tab == 0 ? "phone.fill" : "call")
//                        .renderingMode(.template)
//                }
//                .tag(3)
//            
//        }
       
//        .onAppear {
//            #if os(iOS)
//            let appearance = UITabBarAppearance()
//            appearance.configureWithDefaultBackground()
//
//            let green = UIColor.systemGreen
//
//            func apply(_ itemAppearance: UITabBarItemAppearance) {
//                itemAppearance.normal.badgeBackgroundColor = green
//                itemAppearance.selected.badgeBackgroundColor = green
//                itemAppearance.normal.badgeTextAttributes = [.foregroundColor: UIColor.white]
//                itemAppearance.selected.badgeTextAttributes = [.foregroundColor: UIColor.white]
//            }
//
//            apply(appearance.stackedLayoutAppearance)
//            apply(appearance.inlineLayoutAppearance)
//            apply(appearance.compactInlineLayoutAppearance)
//
//            UITabBar.appearance().standardAppearance = appearance
//            UITabBar.appearance().scrollEdgeAppearance = appearance
//            #endif
//        }
        
        
    }
}

#Preview {
    ContentView()
}

