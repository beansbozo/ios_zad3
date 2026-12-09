//
//  ContentView.swift
//  Zadanie3
//
//  Created by student on 19/11/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var message = "Listening to gestures..."
    @State private var color: Color = .white
    @State private var isShowingDialog = false
    @State private var wasShaken = false
    
    var body: some View {
        VStack {
            Text(message)
            NavigationLink(destination: SecondView(wasShaken: $wasShaken)) {
                Text("Go to the second view")
                    .padding(10)
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(.gray)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(Rectangle())
        .onTapGesture(count: 1) { self.message = "Tap!" }
        .onTapGesture(count: 2) { self.message = "Double Tap!" }
        .onTapGesture(count: 3) { self.message = "Triple Tap!" }
        .onLongPressGesture(minimumDuration: 2, perform: {self.message = "Long press"})
        .gesture(MagnifyGesture()
            .onChanged {_ in self.message = "Pinch"}
                 )
        .gesture(DragGesture()
            .onEnded{_ in self.message = "Swipe"}
        )
        .onReceive(NotificationCenter.default.publisher(for: .deviceDidShakeNotification)) {
            _ in self.message = "Shaken"
        }
        .confirmationDialog(
            "Do you want to change the background color?",
            isPresented: $isShowingDialog,
            titleVisibility: .visible
            ) {
                Button("Yes") { self.color = ColorHelper.getRandomColor() }
                Button("No", role: .destructive) { }
                Button("Cancel", role: .cancel) { }
            }
        

        
    }
}
extension NSNotification.Name {
    public static let deviceDidShakeNotification = NSNotification.Name("DeviceShakeNotification")
}

extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        super.motionEnded(motion, with: event)
        NotificationCenter.default.post(name: .deviceDidShakeNotification, object: event)
    }
}
enum ColorHelper {
    static func getRandomColor() -> Color {
        Color(
            red:    .random(in: 0...1),
            green:    .random(in: 0...1),
            blue:    .random(in: 0...1)
        )
    }
}


#Preview {
    ContentView()
}
