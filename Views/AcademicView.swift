//
//  AcademicView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI

struct AcademicView: View {
// MARK: - PROPERTIES
    var academics: [Academic] = academicsData
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .center, spacing: 20) {
                ForEach(academics) { item in
                    AcademicCardsView(academic: item)
                }
            }
            //.frame(maxWidth: 640)
            .padding(.horizontal)
            .padding(.top, 20)
        }
    }
        
}

#Preview {
    AcademicView()
}
