//
//  GuideView.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 6/20/24.
//

import SwiftUI

struct GuideView: View {
    // MARK: - PROPERTIES
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 15) {
                HeaderComponent()
            
                Text("Get Started!")
                    .fontWeight(.black)
                    .font(.largeTitle)
                    .foregroundColor(Color.blue)
                
                Text("Follow the steps to navigate through the HS Tracker App")
                    .lineLimit(nil)
                    .foregroundColor(Color.gray)
                
                Spacer(minLength: 5)
                
                VStack(alignment: .trailing, spacing: 15) {
                    GuideComponent(title: "First Step", subtitle: "", description: "Navigate to the Profile Tab View of the app and record your personal details with grad year.", icon: "1.")
                    GuideComponent(title: "Second Step", subtitle: "", description: "Open the Academics Tab View and set your goals for academic achievements.", icon: "2.")
                    GuideComponent(title: "Third Step", subtitle: "", description: "Likewise for the Class and Grades/GPA cards, fill out the corresponding fields for each form.", icon: "3.")
                    GuideComponent(title: "Fourth Step", subtitle: "", description: "Open the Extracurriculars Tab View and record your details similar to that of the Academics Tab View.", icon: "4.")
                    GuideComponent(title: "Fifth Step", subtitle: "", description: "Finally, click on the College Tab View which will take you to a College Readiness View. This view will show the status of each of the form views submitted in the previous steps and the student progress. Click on College Readiness Progress Chart which will show student progress in the bar chart.", icon: "5.")
                }
                
                Spacer(minLength: 5)
                
                Button(action: {
                    // ACTION
                    //print("A button was tapped.")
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


#Preview {
    GuideView()
}
