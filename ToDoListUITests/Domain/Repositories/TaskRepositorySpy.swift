import Foundation

@testable import ToDoList

final class TaskRepositorySpy: TaskRepository {
    private(set) var addTaskCalled = 0
    private(set) var deleteTaskCalled = 0
    private(set) var updateTaskCalled = 0
    private(set) var toggleTaskCalled = 0
    private(set) var getTasksCalled = 0
    
    private(set) var addTaskReceived: TaskEntity?
    private(set) var deleteTaskReceived: TaskEntity?
    private(set) var updateTaskReceived: TaskEntity?
    private(set) var toggleTaskReceived: TaskEntity?
    var getTasksReceived: [TaskEntity] = []
    
    func getTasks() -> [TaskEntity] {
        getTasksCalled += 1
        return getTasksReceived
    }
    
    func addTask(_ task: TaskEntity) {
        addTaskCalled += 1
        addTaskReceived = task
    }
    
    func deleteTask(_ task: TaskEntity) {
        deleteTaskCalled += 1
        deleteTaskReceived = task
    }
    
    func updateTask(_ task: TaskEntity) {
        updateTaskCalled += 1
        updateTaskReceived = task
    }
    
    func toggleTask(_ task: TaskEntity) {
        toggleTaskCalled += 1
        toggleTaskReceived = task
    }
}
