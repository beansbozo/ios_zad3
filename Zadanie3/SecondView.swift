import SwiftUI
import CoreLocation

struct SecondView: View {

    @Binding var wasShaken: Bool
    @State private var backgroundColor: Color = .white
    @StateObject private var locationManager = LocationManager()
    @State private var latitude: String = ""
    @State private var longitude: String = ""
    @State private var address: String = ""

    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Second View")
                    .font(.largeTitle)

                if wasShaken {
                    Text("Device was shaken!")
                        .foregroundColor(.green)
                } else {
                    Text("Device was not shaken.")
                        .foregroundColor(.red)
                }
                Divider()
                    .padding(.vertical, 10)

                Button("Get localization") {
                    locationManager.checkLocationAuthorization()
                    guard let location = locationManager.location else { return }

                    self.latitude = location.coordinate.latitude.description
                    self.longitude = location.coordinate.longitude.description

                    CLGeocoder().reverseGeocodeLocation(location) { placemarks, _ in
                        guard let p = placemarks?.first else { return }
                        DispatchQueue.main.async {
                            self.address = [
                                p.location?.description,
                                p.thoroughfare,
                                p.subAdministrativeArea,
                                p.isoCountryCode,
                                p.country
                            ]
                            .compactMap { $0 }
                            .joined(separator: ", ")
                        }
                    }
                }
                .buttonStyle(.borderedProminent)

                Text("Latitude: \(latitude)")
                Text("Longitude: \(longitude)")
                Text("Address: \(address)")
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding()
        }
        .onAppear {
            if wasShaken {
                backgroundColor = ColorHelper.getRandomColor()
            } else {
                backgroundColor = .white
            }
        }
        .onReceive(
            NotificationCenter.default.publisher(
                for: .deviceDidShakeNotification
            )
        ) { _ in
            backgroundColor = ColorHelper.getRandomColor()
            wasShaken = true
        }
        .navigationTitle("Second Screen")
        .navigationBarTitleDisplayMode(.inline)
    }
}

