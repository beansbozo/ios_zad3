import SwiftUI

struct SecondView: View {

    @Binding var wasShaken: Bool
    @State private var backgroundColor: Color = .white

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
            }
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

