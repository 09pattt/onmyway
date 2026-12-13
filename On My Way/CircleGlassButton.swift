//
//  CircleGlassButton.swift
//  On My Way
//
//  Created by พัดพัด on 13/12/26.
//

import SwiftUI

struct CircleGlassButton: View {
    var size: CGFloat = 48
    var iconSize: CGFloat = 18
    var icon: String = "pointer.arrow.rays"

    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: iconSize))
                .fontWeight(.semibold)
                .frame(width: size, height: size)
                .foregroundStyle(.primary)
        }
        .buttonStyle(.plain)
        .glassEffect(.regular.interactive(), in: .circle)
    }
}
