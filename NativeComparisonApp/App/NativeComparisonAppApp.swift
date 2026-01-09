import SwiftUI

@main
struct NativeComparisonAppApp: App {
    @StateObject private var store = ItemStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
