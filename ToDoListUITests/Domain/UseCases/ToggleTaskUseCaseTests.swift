import Testing
@testable import ToDoList

@Suite
struct ToggleTaskUseCaseTests {
    
    @Test
    func executeCallsRepositoryToggleTask() {
        // GIVEN
        let repository = TaskRepositorySpy()
        let sut = ToggleTaskUseCase(repository: repository)
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.execute(task)
        
        // THEN
        #expect(repository.toggleTaskCalled == 1)
        #expect(repository.toggleTaskReceived?.id == task.id)
        #expect(repository.toggleTaskReceived?.title == task.title)
        #expect(repository.toggleTaskReceived?.isCompleted == task.isCompleted)
    }
}

