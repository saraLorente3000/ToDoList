import Testing
@testable import ToDoList

@Suite
struct DeleteTaskUseCaseTests {
    
    @Test
    func executeCallsRepositoryDeleteTask() {
        // GIVEN
        let repository = TaskRepositorySpy()
        let sut = DeleteTaskUseCase(repository: repository)
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.execute(task)
        
        // THEN
        #expect(repository.deleteTaskCalled == 1)
        #expect(repository.deleteTaskReceived?.id == task.id)
        #expect(repository.deleteTaskReceived?.title == task.title)
        #expect(repository.deleteTaskReceived?.isCompleted == task.isCompleted)
    }
}
