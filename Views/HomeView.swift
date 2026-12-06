//
//  HomeView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI

struct HomeView: View {
    @State private var anmiatedGradient: Bool = false
    @State var showInfo: Bool = false
    @State var showGuide: Bool = false
    private let startColor: Color = .blue
    private let endColor: Color = .green
    
    var body: some View {
        VStack(spacing: 20) {
                VStack {
                    HeaderView(showInfoView: $showInfo, showGuideView: $showGuide)
                }
                Image(systemName: "graduationcap.fill").resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 120)
                    .foregroundColor(.white)
                    .padding(.top, 120)
                
                
                Text("About the App").font(.system(.title, design: .serif)).fontWeight(.bold)
                    .foregroundColor(Color("ColorWhiteMedium")).bold().multilineTextAlignment(.leading)
                
                Text("High School Tracker is a portfolio app that manages students' high school experiences with ease. This app includes features to track student information and progress throughout the high school. Get started by clicking on the question mark (help)!")
                    .fontWeight(.semibold)
                    
                    .foregroundColor(Color("ColorWhiteMedium"))
                
                Spacer()
            } .frame(maxWidth: .infinity)
                .foregroundColor(.black)
                .padding(.horizontal)
                .multilineTextAlignment(.center)
                .background {
                    LinearGradient(colors: [startColor, endColor], startPoint: .topLeading, endPoint: .bottomTrailing)
                        .edgesIgnoringSafeArea(.all)
                        .hueRotation(.degrees(anmiatedGradient ? 45 : 0))
                        .onAppear() {
                            withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                                anmiatedGradient.toggle()
                            }
                        }
                }
        }
        
    }
       


#Preview {
    HomeView()
}
