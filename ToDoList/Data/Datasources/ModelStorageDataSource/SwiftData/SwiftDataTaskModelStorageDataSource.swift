import Foundation
import SwiftData

@MainActor
final class SwiftDataTaskModelStorageDataSource: TaskModelStorageDataSource {
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func load() -> [TaskModel] {
        return (try? context.fetch(FetchDescriptor<TaskModel>())) ?? []
    }
    
    func save(_ tasks: [TaskModel]) {
        let existing = (try? context.fetch(FetchDescriptor<TaskModel>())) ?? []
        existing.forEach { context.delete($0) }
        tasks.forEach { context.insert($0) }
        try? context.save()
    }
}
