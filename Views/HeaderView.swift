//
//  HeaderView.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 6/15/24.
//

import SwiftUI

struct HeaderView: View {
    @Binding var showInfoView: Bool
    @Binding var showGuideView: Bool
    let haptics = UINotificationFeedbackGenerator()
    
    var body: some View {
        HStack {
            Button(action: {
                self.haptics.notificationOccurred(.success)
                self.showInfoView.toggle()
            }) {
                Image(systemName: "info.circle")
                     .font(.system(size: 24, weight: .regular))
            }
            .accentColor(Color.primary)
            .sheet(isPresented: $showInfoView) {
                InfoView()
            }
            
            Spacer()
            
            Button(action: {
                self.haptics.notificationOccurred(.success)
                self.showGuideView.toggle()
            }) {
                Image(systemName: "questionmark.circle")
                     .font(.system(size: 24, weight: .regular))
            }
            .accentColor(Color.primary)
            .sheet(isPresented: $showGuideView) {
                GuideView()
            }
            
            
        }
    }
}

struct HeaderView_Previews: PreviewProvider {
    @State static var showInfo: Bool = false
    @State static var showGuide: Bool = false
    
    static var previews: some View {
        HeaderView(showInfoView: $showInfo, showGuideView: $showGuide)
            .previewLayout(.fixed(width: 375, height: 80))
    }
}
