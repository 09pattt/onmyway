//
//  CircleGlassButton.swift
//  On My Way
//
//  Created by พัดพัด on 13/12/26.
//

import SwiftUI

struct CircleGlassButton: View {
    var size: CGFloat = circle_size
    var iconSize: CGFloat = icon_size
    var icon: String = default_icon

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
