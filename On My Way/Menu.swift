//
//  CircleGlassMenu.swift
//  On My Way
//
//  Created by พัดพัด on 17/12/26.
//

import SwiftUI

struct CircleGlassMenu: View {
    var size: CGFloat = circle_size
    var icon: String = "text.menu"

    var body: some View {
        Menu {
            Button {
                print("1 selected")
            } label: {
                Label("My Profile", systemImage: "person.fill")
            }

            Button {
                print("2 selected")
            } label: {
                Label("Edit page order", systemImage: "square.3.layers.3d.top.filled")
            }

            Button {
                print("3 selected")
            } label: {
                Label("Settings", systemImage: "gear")
            }
        } label: {
            Image(systemName: icon)
                .font(.system(size: icon_size, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: size, height: size)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .glassEffect(.regular.interactive(), in: .circle)
    }
}
