import SwiftData
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var coordinator: Coordinator
    
    var body: some View {
        Group {
            coordinator.makeTaskView()
        }
    }
}

#Preview {
    ContentView()
}
