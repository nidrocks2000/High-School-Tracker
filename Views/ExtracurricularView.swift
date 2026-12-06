//
//  ExtracurricularView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI

struct ExtracurricularView: View {
    var extracurricular: [Extracurricular] = ExtracurricularData
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .center, spacing: 20) {
                ForEach(extracurricular) { item in
                    ExtracurricularCardsView(extracurricular: item)
                }
            }
//            .frame(maxWidth: 640)
            .padding(.horizontal)
            .padding(.top, 20)
        }
    }
}

#Preview {
    ExtracurricularView()
}
