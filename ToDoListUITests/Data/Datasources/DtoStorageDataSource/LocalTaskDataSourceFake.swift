import Foundation

@testable import ToDoList

final class TaskDtoStorageDataSourceFake: TaskDtoStorageDataSource {
    func load() -> [TaskDto] {
        stored
    }

    func save(_ dtos: [TaskDto]) {
        self.stored = dtos
    }

    var stored = [TaskDto]()

}

