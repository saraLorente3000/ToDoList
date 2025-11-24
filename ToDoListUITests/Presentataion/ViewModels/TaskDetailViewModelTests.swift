import Testing

@testable import ToDoList

@Suite
struct TaskDetailViewModelTests {
    
    @Test
    func initWithoutTask() {
        // GIVEN
        let repository = TaskRepositoryMock()
        
        // WHEN
        let sut = TaskDetailViewModel(task: nil,
                                      addTaskUseCase: AddTaskUseCase(repository: repository),
                                      updateTaskUseCase: UpdateTaskUseCase(repository: repository))
        
        // THEN
        #expect(sut.isEditMode == false)
        #expect(sut.title == "")
        #expect(sut.description == "")
    }
    
    @Test
    func initWithTask() {
        // GIVEN
        let existingTask = TaskEntity.dummy()
        let repository = TaskRepositoryMock()
        
        // WHEN
        let sut = TaskDetailViewModel(task: existingTask,
                                      addTaskUseCase: AddTaskUseCase(repository: repository),
                                      updateTaskUseCase: UpdateTaskUseCase(repository: repository))
        
        // THEN
        #expect(sut.isEditMode == true)
        #expect(sut.title == existingTask.title)
        #expect(sut.description == existingTask.description)
    }
    
    @Test
    func saveWithoutTaskAddCaseUse() {
        // GIVEN
        let repository = TaskRepositoryMock()
        let sut = TaskDetailViewModel(task: nil,
                                      addTaskUseCase: AddTaskUseCase(repository: repository),
                                      updateTaskUseCase: UpdateTaskUseCase(repository: repository))
        sut.title = "New task"
        sut.description = "Description"
        
        // WHEN
        sut.save()
        
        // THEN
        #expect(repository.addTaskReceived.count == 1)
        #expect(repository.addTaskReceived.first?.title == "New task")
        #expect(repository.updateTaskReceived.isEmpty)
    }
    
    @Test
    func saveWithTaskUpdateCaseUse() {
        // GIVEN
        let existingTask = TaskEntity.dummy()
        let repository = TaskRepositoryMock()

        let sut = TaskDetailViewModel(task: existingTask,
                                      addTaskUseCase: AddTaskUseCase(repository: repository),
                                      updateTaskUseCase: UpdateTaskUseCase(repository: repository))
        sut.title = "Updated title"
        
        // WHEN
        sut.save()
        
        // THEN
        #expect(repository.updateTaskReceived.count == 1)
        #expect(repository.updateTaskReceived.first?.title == "Updated title")
        #expect(repository.addTaskReceived.isEmpty)
    }
}
