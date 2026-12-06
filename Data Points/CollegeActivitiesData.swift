//
//  CollegeActivitiesData.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 6/25/24.
//

import Foundation

struct CollegeActivitiesData: Identifiable {
    var id = UUID()
    var activity: String
    var percentage: Double
}

var weekSales: [CollegeActivitiesData] = [
    CollegeActivitiesData(activity: "GPA", percentage: randomNumber()),
    CollegeActivitiesData(activity: "Test Scores", percentage: randomNumber()),
    CollegeActivitiesData(activity: "Leadership Roles", percentage: randomNumber()),
    CollegeActivitiesData(activity: "Activities", percentage: randomNumber()),
    CollegeActivitiesData(activity: "Essay", percentage: randomNumber()),
    CollegeActivitiesData(activity: "Recommendations", percentage: randomNumber()),
    CollegeActivitiesData(activity: "Community Service", percentage: randomNumber())
]

func randomNumber() -> Double {
    return Double.random(in: 0...100)
}
