//
//  PeopleView.swift
//  On My Way
//
//  Created by พัดพัด on 14/12/26.
//
import SwiftUI

struct PeopleView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(0..<50) { index in
                    Text("Person \(index)")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
        .safeAreaBar(edge: .top) {
            HStack(alignment: .top) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("People")
                        .font(.system(size: page_title_size, weight: .bold, design: .default))
                        .foregroundStyle(.primary)

                    HStack(alignment: .center, spacing: 4) {
                        Circle()
                            .fill(.green)
                            .frame(width: 7, height: 7)

                        Text("4 people active now")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                CircleGlassButton(
                    size: 48,
                    iconSize: 24,
                    icon: "plus"
                ) {
                    print("Button pressed")
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
        }
        .scrollEdgeEffectStyle(.soft, for: .top)
    }
}
