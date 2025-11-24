import Testing
@testable import ToDoList

@Suite
struct UpdateTaskUseCaseTests {
    
    @Test
    func executeCallsRepositoryUpdateTask() {
        // GIVEN
        let repository = TaskRepositorySpy()
        let sut = UpdateTaskUseCase(repository: repository)
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.execute(task)
        
        // THEN
        #expect(repository.updateTaskCalled == 1)
        #expect(repository.updateTaskReceived?.id == task.id)
        #expect(repository.updateTaskReceived?.title == task.title)
        #expect(repository.updateTaskReceived?.isCompleted == task.isCompleted)
    }
}
