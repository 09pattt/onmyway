//
//  HomeView.swift
//  On My Way
//
//  Created by พัดพัด on 14/12/26.
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    VStack(alignment: .leading, spacing: 6) {
                        Text(greeting_on_time())
                            .font(.title.bold())
                            .foregroundStyle(Color.accentColor)

                        Text("What are you doing today?")
                            .foregroundStyle(.secondary)
                    }
                    .fontDesign(.rounded)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Quick actions")
                            .font(.headline)

                        HStack(spacing: 12) {
                            ActionButton(
                                title: "Create",
                                icon: "plus.circle.fill"
                            )

                            ActionButton(
                                title: "Explore",
                                icon: "map.fill"
                            )

                            ActionButton(
                                title: "Moments",
                                icon: "camera.fill"
                            )
                        }
                    }
                    
                    Text("Your next meetup")
                        .font(.headline)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Pick up new MacBook")
                            .font(.title2.bold())

                        Label("Apple Central World, Bangkok",
                              systemImage: "mappin")
                            .foregroundStyle(.secondary)

                        Label("Today · 16:30",
                              systemImage: "clock")
                            .foregroundStyle(.secondary)

                        Label("Napat Phonpattaranon",
                              systemImage: "person.fill")
                            .foregroundStyle(.secondary)

                        Button(action: {}) {
                            Text("View meetup")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                    .background(.regularMaterial)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 20)
                    )
                    
                    VStack(spacing: 10) {
                        ForEach(0..<30) { index in
                            Text("Person \(index)")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.gray.opacity(0.15))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    .padding()
                }
                .padding()
            }
            //.navigationTitle("On My Way")
            //.navigationBarTitleDisplayMode(.inline)
            .safeAreaBar(edge: .top) {
                HStack(alignment: .top) {

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Home")
                            .font(.system(size: 34, weight: .bold, design: .default))
                            .foregroundStyle(.primary)

                        HStack(alignment: .center, spacing: 4) {
                            Image(systemName: "location.fill")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(.secondary)

                            Text("Pathumwan District, Bangkok")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(.secondary)
                        }
                    }

                    Spacer()

                    CircleGlassButton(
                        size: 48,
                        iconSize: 24,
                        icon: "text.menu"
                    ) {
                        print("Home menu button pressed")
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 16)
            }
            .scrollEdgeEffectStyle(.soft, for: .top)
        }
    }
}

struct ActionButton: View {
    let title: String
    let icon: String

    var body: some View {
        Button(action: {}) {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.title)

                Text(title)
                    .font(.caption.bold())
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}
