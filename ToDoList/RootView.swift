import SwiftUI

struct RootView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var theme = ThemeManager()
    
    var body: some View {
       // let coordinator = Coordinator.live(using: .json)
        let coordinator = Coordinator.live(using: .swiftData(context))
     //   let coordinator = Coordinator.live(using: .userDefaults)
        ContentView()
            .environmentObject(coordinator)
            .environmentObject(theme)
            .preferredColorScheme(theme.selected)
    }
}
