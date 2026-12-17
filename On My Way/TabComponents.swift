//
//  AppTab.swift
//  On My Way
//
//  Created by พัดพัด on 17/12/26.
//


import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            MeetupView()
                .tabItem {
                    Label("Meetup", systemImage: "point.bottomleft.forward.to.arrow.triangle.scurvepath.fill")
                }

            MapView()
                .tabItem {
                    Label("Map", systemImage: "map.fill")
                }

            PeopleView()
                .tabItem {
                    Label("People", systemImage: "person.2.fill")
                }

            ProfileView()
                .tabItem {
                    Label("Me", systemImage: "person.crop.circle")
                }
        }
    }
}
