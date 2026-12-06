//
//  PortalView.swift
//  EasyPort3
//
//  Created by Nideesh Ramesh Rapaku on 12/28/23.
//

import SwiftUI

struct PortalView: View {
    var body: some View {
        TabView { 
            HomeView().tabItem({
                Image(systemName: "house")
                Text("Home")
            })
            ProfileView().tabItem({
                Image("tabicon-settings")
                Text("Profile")
            })
            AcademicView().tabItem({
                Image("tabicon-book")
                Text("Academics")
            })
            ExtracurricularView().tabItem({
                Image("tabicon-branch")
                Text("Extracurriculars")
            })
            CollegeReadinessView().tabItem({
                Image(systemName: "graduationcap.fill")
                Text("College")
            })
    }
        .edgesIgnoringSafeArea(.top)
        .accentColor(Color.primary)
    }
}

#Preview {
    PortalView()
}
