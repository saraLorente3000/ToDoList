import SwiftData
import SwiftUI

@main
struct ToDoListApp: App {
   
    var body: some Scene {
        WindowGroup {
            RootView()
        }.modelContainer(for: [TaskModel.self])
    }
}
