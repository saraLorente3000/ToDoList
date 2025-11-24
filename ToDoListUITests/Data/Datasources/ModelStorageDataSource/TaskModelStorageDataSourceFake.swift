import Foundation

@testable import ToDoList

final class TaskModelStorageDataSourceFake: TaskModelStorageDataSource {
    private var storage : [TaskModel] = []
    
    func load() -> [TaskModel] {
        storage
    }
    
    func save(_ task: [TaskModel]) {
        storage = task
    }
}
