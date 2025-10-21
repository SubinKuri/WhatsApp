//
//  Message.swift
//  WhatsApp
//
//  Created by subin kurian on 12/10/25.
//

import Foundation
struct Message:Identifiable{
    
    let id :Int
    let text: String
        let isSender: Bool
        let time: String
        let dateLabel: String?
}
