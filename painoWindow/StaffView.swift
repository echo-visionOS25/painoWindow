//
//  StaffView.swift
//  painoWindow
//
//  Created by AUNG TAYZA OO on 7/8/25.
//

import SwiftUI

struct StaffView: View {
    var space: CGFloat = 1
    var body: some View {
        VStack(spacing: 10 * space) {
                   ForEach(0..<5) { _ in
                       Rectangle()
                           .frame(height: 2)
                           .foregroundColor(.black)
                   }
               }
    }
}

#Preview {
    StaffView(space: 2)
}
