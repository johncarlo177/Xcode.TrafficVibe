import SwiftUI
import MapKit

struct DriveView: View {
    @StateObject var viewModel = DriveViewModel()

    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )
    )

    var body: some View {
        ZStack {
            // Actual MapKit view using iOS 17+ API
            Map(position: $cameraPosition, interactionModes: .all) {
                // Intersection marker using the new Annotation API
                if let intersection = viewModel.intersection {
                    Annotation(
                        intersection.name,
                        coordinate: CLLocationCoordinate2D(latitude: intersection.lat, longitude: intersection.lon)
                    ) {
                        // Custom Marker
                        VStack(spacing: 4) {
                            Image(systemName: "trafficlight")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 30, height: 30)
                                .foregroundColor(phaseColor(viewModel.signal.phase))
                                .background(Circle().fill(Color.white).frame(width: 40, height: 40))
                                .shadow(radius: 3)
                            
                            Text(intersection.name)
                                .font(.caption2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.black.opacity(0.8), in: RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }
            .mapStyle(.standard)
            .mapControls {
                MapUserLocationButton()
                MapCompass()
                MapScaleView()
            }
            .ignoresSafeArea(.all)

            // Overlay UI - transparent background so map shows through
            VStack {
                Text(viewModel.intersection?.name ?? "Unknown Intersection")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.black.opacity(0.6), in: RoundedRectangle(cornerRadius: 10))
                    .padding(.top)

                Spacer()

                // Traffic light status
                HStack {
                    Circle()
                        .fill(phaseColor(viewModel.signal.phase))
                        .frame(width: 80, height: 80)
                        .overlay(Circle().stroke(Color.white, lineWidth: 2))
                        .shadow(radius: 5)

                    Text("\(viewModel.signal.secondsRemaining) Seconds")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black.opacity(0.6), in: RoundedRectangle(cornerRadius: 10))

                    Spacer()
                }
                .padding()

                // Start and Stop Drive buttons
                HStack {
                    Button(action: { viewModel.startCountdown() }) {
                        Text("Start Drive")
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }

                    Button(action: { viewModel.stop() }) {
                        Text("Stop Drive")
                            .padding()
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                .padding()
            }
        }
        .onAppear {
            // Set the camera to the initial intersection when the view appears
            updateCameraPosition()
            viewModel.startCountdown() // Start countdown when the view appears
        }
    }

    // Function to update the camera to the intersection's location
    private func updateCameraPosition() {
        if let intersection = viewModel.intersection {
            withAnimation(.easeInOut(duration: 1.0)) {
                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: intersection.lat, longitude: intersection.lon),
                        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                    )
                )
            }
        }
    }

    // Set phase color based on the traffic light phase
    private func phaseColor(_ phase: TrafficLightPhase) -> Color {
        switch phase {
        case .green: return .green
        case .yellow: return .yellow
        case .red: return .red
        }
    }
}
