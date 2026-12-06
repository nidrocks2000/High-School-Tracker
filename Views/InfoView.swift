//
//  InfoView.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 6/13/24.
//

import SwiftUI

struct InfoView: View {
    @Environment (\.presentationMode) var presentationMode
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .center, spacing: 20) {
                HeaderComponent()
                
                Text("App Info")
                    .fontWeight(.black)
                    .font(.largeTitle)
                    .foregroundColor(Color.blue)
                
                AppInfoView()
                
                Spacer(minLength: 10)
                
                Button(action: {
                    // ACTION
                    // print("A button was tapped.")
                    self.presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Continue".uppercased())
                        .font(.headline)
                        .padding()
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .background(Capsule().fill(Color.blue))
                        .foregroundColor(Color.white)
                }
            }
            .frame(minWidth: 0, maxWidth: .infinity)
            .padding(.top, 15)
            .padding(.bottom, 25)
            .padding(.horizontal, 25)
        }
    }
}

struct AppInfoView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            RowAppInfoView(ItemOne: "Application", ItemTwo: "High School Tracker").multilineTextAlignment(.trailing)
            RowAppInfoView(ItemOne: "Compatibility", ItemTwo: "iPhone Compatible").multilineTextAlignment(.trailing)
            RowAppInfoView(ItemOne: "Developed by", ItemTwo: "Nideesh Rapaku").multilineTextAlignment(.trailing)
            RowAppInfoView(ItemOne: "Purpose", ItemTwo: "Manage student's high school experiences with ease.").multilineTextAlignment(.trailing)
        }
    }
}

struct RowAppInfoView: View {
    // MARK: - PROPERTIES
    var ItemOne: String
    var ItemTwo: String
    
    var body: some View {
        VStack {
            HStack {
                Text(ItemOne).foregroundColor(Color.gray)
                Spacer()
                Text(ItemTwo)
            }
            Divider()
        }
    }
}

#Preview {
    InfoView()
}
