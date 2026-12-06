////
////  StartButtonView.swift
////  EasyPort3
////
////  Created by Nideesh Ramesh Rapaku on 12/28/23.
////
//
//import SwiftUI
//
//struct StartButtonView: View {
//    @AppStorage("isOnboarding") var isOnboarding: Bool?
//    var body: some View {
//        Button(action: {
//            isOnboarding = true
//        })
//        {
//            HStack(spacing: 8) {
//           Text("Start")
//            
//           Image(systemName: "arrow.right.circle")
//            .imageScale(.large)
//        }
//            .padding(.horizontal, 16)
//            .padding(.vertical, 10)
//            .background(Capsule().strokeBorder(Color.white, lineWidth: 1.25))
//        } //: BUTTON
//        .accentColor(Color.white)
//    }
//}
//
//#Preview {
//    StartButtonView().preferredColorScheme(.dark)
//        .previewLayout(.sizeThatFits)
//}
