//
//  Utils.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import Foundation

extension Date {
    var startOfDay: Date {
        return Calendar.current.startOfDay(for: self)
    }
  
    var previousDay: Date {
        return Calendar.current.date(byAdding: .day, value: -1, to: self)!
    }
}
