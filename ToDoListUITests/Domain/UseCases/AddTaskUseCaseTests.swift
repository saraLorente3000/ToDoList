import Testing
@testable import ToDoList

@Suite
struct AddTaskUseCaseTests {
    
    @Test
    func executeCallsRepositoryAddTask() {
        // GIVEN
        let repository = TaskRepositorySpy()
        let sut = AddTaskUseCase(repository: repository)
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.execute(task)
        
        // THEN
        #expect(repository.addTaskCalled == 1)
        #expect(repository.addTaskReceived?.id == task.id)
        #expect(repository.addTaskReceived?.title == task.title)
        #expect(repository.addTaskReceived?.isCompleted == task.isCompleted)
    }
}

