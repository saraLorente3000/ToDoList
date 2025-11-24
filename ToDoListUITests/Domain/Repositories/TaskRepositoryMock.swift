import Foundation

@testable import ToDoList

final class TaskRepositoryMock: TaskRepository {
    private(set) var addTaskReceived: [TaskEntity] = []
    private(set) var deleteTaskReceived: [TaskEntity] = []
    private(set) var updateTaskReceived: [TaskEntity] = []
    private(set) var toggleTaskReceived: [TaskEntity] = []
    var getTasksReceived: [TaskEntity] = []
    
    func getTasks() -> [TaskEntity] {
        getTasksReceived
    }
    
    func addTask(_ task: TaskEntity) {
        addTaskReceived.append(task)
    }
    
    func deleteTask(_ task: TaskEntity) {
        deleteTaskReceived.append(task)
    }
    
    func updateTask(_ task: TaskEntity) {
        updateTaskReceived.append(task)
    }
    
    func toggleTask(_ task: TaskEntity) {
        toggleTaskReceived.append(task)
    }
}
