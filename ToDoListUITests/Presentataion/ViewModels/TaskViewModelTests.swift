import Testing

@testable import ToDoList

@Suite
struct TaskViewModelTests {
    
    @Test
    @MainActor
    func getTasksFromUseCase() {
        // GIVEN
        let repository = TaskRepositoryMock()
        let tasks = TaskEntity.dummylist(count: 2)
        repository.getTasksReceived = tasks
        let sut = TaskViewModel(getAllTasksUseCase: GetAllTasksUseCase(repository: repository),
                                deleteTaskUseCase: DeleteTaskUseCase(repository: repository),
                                toggleTaskUseCase: ToggleTaskUseCase(repository: repository))
        
        // WHEN
        sut.getTasks()
        
        // THEN
        #expect(sut.tasks.count == 2)
        #expect(sut.tasks[0].title == tasks[0].title)
    }
    
    @Test
    func deleteTaskUseCase() {
        // GIVEN
        let repository = TaskRepositoryMock()
        let sut = TaskViewModel(getAllTasksUseCase: GetAllTasksUseCase(repository: repository),
                                deleteTaskUseCase: DeleteTaskUseCase(repository: repository),
                                toggleTaskUseCase: ToggleTaskUseCase(repository: repository))
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.deleteTask(task)
        
        // THEN
        #expect(repository.deleteTaskReceived.count == 1)
        #expect(repository.deleteTaskReceived.first?.id == task.id)
    }
    
    @Test
    func toggleTaskUseCase() {
        // GIVEN
        let repository = TaskRepositoryMock()
        let sut = TaskViewModel(getAllTasksUseCase: GetAllTasksUseCase(repository: repository),
                                deleteTaskUseCase: DeleteTaskUseCase(repository: repository),
                                toggleTaskUseCase: ToggleTaskUseCase(repository: repository))
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.toggleTask(task)
        
        // THEN
        #expect(repository.toggleTaskReceived.count == 1)
        #expect(repository.toggleTaskReceived.first?.id == task.id)
    }
}
