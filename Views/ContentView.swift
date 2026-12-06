//
//  ContentView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI

struct ContentView: View {
    @State private var isShowingPortal: Bool = false
    @State private var anmiatedGradient: Bool = false
    private let startColor: Color = .blue
    private let endColor: Color = .green
    var body: some View {
        //        VStack {
        //            Image(systemName: "globe")
        //                .imageScale(.large)
        //                .foregroundStyle(.tint)
        //            Text("Hello, world!")
        //        }
        //        .padding()
        
        VStack(spacing: 20) {
            Image(systemName: "swift").font(.system(size: 72, weight: .light))
                .padding(.top, 80).padding(.bottom, 64)
            
            Text("Welcome to EasyPort").font(.system(.title, design: .serif)).fontWeight(.bold)
                .foregroundColor(Color("ColorWhiteMedium")).bold().multilineTextAlignment(.leading)
            
            Text("Create a memorable portfolio of your high school experiences.")
                .fontWeight(.semibold)
                .foregroundColor(Color("ColorWhiteMedium"))
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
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
    ContentView()
}
