import SwiftUI

@main
struct JazzRootsApp: App {
    var body: some Scene {
        WindowGroup {
            PlayerView()
                .ignoresSafeArea()
                .background(Color("LaunchBackground").ignoresSafeArea())
                .preferredColorScheme(.dark)
        }
    }
}
