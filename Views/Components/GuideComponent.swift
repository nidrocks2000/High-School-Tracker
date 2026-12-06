//
//  GuideComponent.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 6/20/24.
//

import SwiftUI

struct GuideComponent: View {
    // MARK: - PROPERTIES
    var title: String
    var subtitle: String
    var description: String
    var icon: String
    
    var body: some View {
        HStack(alignment: .center, spacing: 20) {
            Text(icon.uppercased())
                .font(.largeTitle)
                .foregroundColor(Color.blue)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(title.uppercased())
                        .font(.title)
                        .fontWeight(.heavy)
                    Spacer()
                    Text(subtitle.uppercased())
                        .font(.system(size: 16))
                        .fontWeight(.heavy)
                        .foregroundColor(Color.pink)
                }
                Divider().padding(.bottom, 4)
                Text(description)
                    .font(.system(size: 16))
                    .multilineTextAlignment(.leading)
                    .foregroundColor(Color.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

#Preview {
    GuideComponent(title: "Title", subtitle: "Follow the step", description: "This is a placeholder sentence", icon: "1.")
}
