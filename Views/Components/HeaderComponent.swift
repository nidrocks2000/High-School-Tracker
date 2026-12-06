//
//  HeaderComponent.swift
//  Easy Port
//
//  Created by Nideesh Ramesh Rapaku on 6/13/24.
//

import SwiftUI

struct HeaderComponent: View {
    @Environment (\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(alignment: .center, spacing: 20) {
//            Capsule()
//                .frame(width: 120, height: 6)
//                .foregroundColor(Color.secondary)
//                .opacity(0.2)
            Image(systemName: "graduationcap.fill")
                .resizable()
                .scaledToFit()
                .frame(height: 28)
        }
    }
}

#Preview {
    HeaderComponent()
}
