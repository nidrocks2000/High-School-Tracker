//
//  ChartView.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 3/13/24.
//

import SwiftUI
import Charts

struct ChartView: View {
    let width = UIScreen.main.bounds.width
    let height = UIScreen.main.bounds.height
    var body: some View {
        VStack {
            BarChart().frame(width: width - 10, height: height / 2)
        }
        .padding(.horizontal, 20)
        
    }
}


#Preview {
    ContentView()
}

struct ToyShape: Identifiable {
    var color: String
    var type: String
    var count: Int
    var id = UUID()
}

class chartValues: ObservableObject {
    var color: String = ""
    var type: String = ""
    var count: Int = 0
}

struct BarChart: View {
    @ObservedObject private var cardStatusFormVM = cardsStatusFormViewModel()
    
    var barData: [ToyShape] = [
        .init(color: "orange", type: "AV", count: 0),
        .init(color: "purple", type: "Cla", count: 1),
        .init(color: "gray", type: "GG", count: 2),
        .init(color: "yellow", type: "Clu", count: 3),
        .init(color: "blue", type: "S", count: 4),
        .init(color: "green", type: "CS", count: 5)
    ]
    
    
    var body: some View {
        Chart {
            ForEach(barData) { shape in
                BarMark(
                    x: .value("Shape Type", shape.type),
                    y: .value("Total Count", shape.count == 0 ? 
                              (cardStatusFormVM.isAcademicFormInProgress() ? 50 : 100) :
                              shape.count == 1 ? 
                              (cardStatusFormVM.isClassFormInProgress() ? 50 : 100) :
                              shape.count == 2 ?
                              (cardStatusFormVM.isGradesGPAFormInProgress() ? 50 : 100) :
                              shape.count == 3 ?
                              (cardStatusFormVM.isClubFormInProgress() ? 50 : 100) :
                              shape.count == 4 ?
                              (cardStatusFormVM.isSportFormInProgress() ? 50 : 100) :
                              shape.count == 5 ? 
                              (cardStatusFormVM.isCommunityServiceFormInProgress() ? 50 : 100) :
                                50)
                )
                .foregroundStyle(by: .value("Sahep Color", shape.color))
                
            }
        }
        .chartForegroundStyleScale([
            "orange": .orange, "purple": .purple, "gray": .gray, "yellow": .yellow, "blue": .blue, "green": .green
        ])
    }
}


