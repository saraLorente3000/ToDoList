import Testing
@testable import ToDoList

@Suite
struct GetAllTaskUseCaseTests {
    
    @Test
    func executeCallsRepositoryGetAllTask() {
        // GIVEN
        let repository = TaskRepositorySpy()
        let expected = TaskEntity.dummylist(count: 2)
        repository.getTasksReceived = expected
        let sut = GetAllTasksUseCase(repository: repository)
        
        // WHEN
        let result = sut.execute()
        
        // THEN
        #expect(repository.getTasksCalled == 1)
        #expect(result.count == expected.count)
        #expect(result[0].id == expected[0].id)
        #expect(result[1].title == expected[1].title)
    }
}
