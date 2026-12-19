//
//  MeetupView.swift
//  On My Way
//
//  Created by พัดพัด on 14/12/26.
//
import SwiftUI

struct MeetupView: View {
    var body: some View {
        ScrollView {
            Text("Meetup")
        }
        .safeAreaBar(edge: .top) {
            HStack(alignment: .top) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("Meetup")
                        .font(.system(size: page_title_size, weight: .bold, design: .default))
                        .foregroundStyle(.primary)

                    Text("Next meetup at 16:30 today")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                CircleGlassButton(
                    size: 48,
                    iconSize: 24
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
