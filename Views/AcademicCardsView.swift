//
//  AcademicCardsView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI


struct AcademicCardsView: View {
// MARK: - PROPERTIES
    var academics: [Academic] = academicsData
    var academic: Academic
    var hapticImpact = UIImpactFeedbackGenerator(style: .heavy)
    @StateObject var globalString = GlobalString()
    @State private var showModel: Bool = false
    var body: some View {
        
        VStack(alignment: .leading, spacing: 0) {
            //: CARD IMAGE
            Image(academic.image)
                .resizable()
//                .scaledToFit()
                .frame(height: 150)
                .overlay(
                    HStack {
                        Spacer()

                    }
                )
            
                                
            VStack(alignment: .leading, spacing: 12) {
             
            Text(academic.headline)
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
            globalString.image = academic.image
        }
        .sheet(isPresented: self.$showModel) {
            if globalString.image == "AcademicImage1" {
                AcademicVictoriesForm()
            } else if globalString.image == "ClassImage1" {
                ClassesForm()
            } else if globalString.image == "GradesImage1" {
                GradesGPAForm()
            }
        }
        
    }
}

class GlobalString: ObservableObject {
  @Published var image = ""
  @Published var temperature = 0.0
}



#Preview {
    AcademicCardsView(academic: academicsData[0])
}
