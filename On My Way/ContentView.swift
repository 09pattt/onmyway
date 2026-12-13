
import SwiftUI
import MapKit

struct ContentView: View {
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

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Good morning.")
                            .font(.title)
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

struct MeetupView: View {
    var body: some View {
        ScrollView {
            Text("Meetup")
        }
        .safeAreaBar(edge: .top) {
            HStack(alignment: .top) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("Meetup")
                        .font(.system(size: 34, weight: .bold, design: .default))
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

struct MapView: View {
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 13.7466,
                longitude: 100.5393
            ),
            span: MKCoordinateSpan(
                latitudeDelta: 0.04,
                longitudeDelta: 0.04
            )
        )
    )

    var body: some View {
        Map(position: $cameraPosition) {
            Marker(
                "Apple Central World",
                coordinate: CLLocationCoordinate2D(
                    latitude: 13.7466,
                    longitude: 100.5393
                )
            )
        }
        .safeAreaBar(edge: .top) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("On My Map")
                        .font(.system(size: 34, weight: .bold))

                    HStack(spacing: 4) {
                        Circle()
                            .fill(Color.accentColor)
                            .frame(width: 7, height: 7)

                        Text("11 new activities on your map")
                            .font(.system(size: 14, weight: .medium))
                    }
                }

                Spacer()

                CircleGlassButton(size: 48, iconSize: 24) {
                    print("Button pressed")
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
        }
    }
}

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
                        .font(.system(size: 34, weight: .bold, design: .default))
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

struct ProfileView: View {
    var body: some View {
        ScrollView {
            Text("Profile")
        }
        .safeAreaBar(edge: .top) {
            HStack(alignment: .top) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("Username")
                        .font(.system(size: 34, weight: .bold, design: .default))
                        .foregroundStyle(.primary)

                    Text("User's information")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                CircleGlassButton(
                    size: 48,
                    iconSize: 24,
                    icon: "ellipsis"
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
