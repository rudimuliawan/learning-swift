//
//  Item.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
