//
//  MapView.swift
//  On My Way
//
//  Created by พัดพัด on 13/12/26.
//


import SwiftUI
import MapKit

struct MapView: View {
    @State private var cameraPosition: MapCameraPosition = .userLocation(
        followsHeading: false,
        fallback: .region(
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
    )

    var body: some View {
        Map(position: $cameraPosition) {
            UserAnnotation()

            Marker(
                "Apple Central World",
                coordinate: CLLocationCoordinate2D(
                    latitude: 13.7466,
                    longitude: 100.5393
                )
            )
        }
        .mapControls {
            MapUserLocationButton()
            MapCompass()
        }
    }
}
