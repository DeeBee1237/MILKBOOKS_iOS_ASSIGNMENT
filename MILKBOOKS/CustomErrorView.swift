//
//  CustomErrorView.swift
//  MILKBOOKS
//
//

import SwiftUI

// A resuable error view, can customise it later ...

struct CustomErrorView: View {
    
    @Binding var errorText: String?
    
    var body: some View {

        if let errorText {
            Text(errorText)
                .foregroundColor(.red)
        }
            
    }
}

#Preview {
    CustomErrorView(errorText: .constant("This is a test"))
}
