//
//  Date+Extension.swift
//  NASA  Photo Gallery App
//
//  Created by ROHIT on 22/12/25.
//

import Foundation
extension Date {
    func formatted() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: self)
    }

    static let minAPODDate: Date = {
        var components = DateComponents()
        components.year = 1995
        components.month = 6
        components.day = 16
        return Calendar.current.date(from: components)!
    }()
}

