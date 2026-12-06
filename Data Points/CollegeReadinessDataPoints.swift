//
//  CollegeReadinessDataPoints.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 3/13/24.
//

import Foundation

struct CollegeReadinessDataPoints: Identifiable {
    var id = UUID().uuidString
    var field: String
    var percentage: Int
    var type: String = "Status"
    
}
