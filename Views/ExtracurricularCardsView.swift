//
//  ExtracurricularCardsView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI

struct ExtracurricularCardsView: View {
    var extracurriculars: [Extracurricular] = ExtracurricularData
    var extracurricular: Extracurricular
    var hapticImpact = UIImpactFeedbackGenerator(style: .heavy)
    @StateObject var globalString = GlobalString()
    @State private var showModel: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            //: CARD IMAGE
            Image(extracurricular.image)
                .resizable()
                .frame(height: 150)
                .overlay(
                    HStack {
                        Spacer()
                    }
                )
            
            
            VStack(alignment: .leading, spacing: 12) {
                // HEADLINE
                Text(extracurricular.headline)
                    .font(.system(.subheadline, design: .serif))
                    .foregroundColor(Color.gray)
                    .italic()
            }
            .padding()
            .padding(.bottom, 12)
        }
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color("ColorBlackTransparentLight"), radius: 8, x: 0, y: 0)
        .onTapGesture {
            self.hapticImpact.impactOccurred()
            self.showModel = true
            globalString.image = extracurricular.image
        }
        .sheet(isPresented: self.$showModel) {
            if globalString.image == "ClubImage1" {
                ClubsForm()
            } else if globalString.image == "SportsImage1" {
                SportsForm()
            } else if globalString.image == "CommunityServiceImage1" {
                CommunityServiceForm()
            }
        }
    }
}

    
    #Preview {
        ExtracurricularCardsView( extracurricular: ExtracurricularData[0])
    }

