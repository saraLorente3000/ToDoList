import Foundation
import Testing

@testable import ToDoList

@Suite
@MainActor
struct DataTaskRepositoryTests {
    
    @Test
    func getTask() async throws {
        // GIVEN
        let (sut, datasource, _) = makeSUT()
        datasource.save(TaskModel.dummylist(count: 2))
        
        // WHEN
        let result = sut.getTasks()
        
        // GIVEN
        #expect(result.count == 2)
        #expect(result.map(\.title).sorted() == ["Dummy title 1", "Dummy title 2"])
    }
    
    @Test
    func addTask() {
        // GIVEN
        let (sut, datasource, _) = makeSUT()
        let task = TaskEntity.dummy()
        
        // WHEN
        sut.addTask(task)
        let saved = datasource.load()
        
        // THEN
        #expect(saved.count == 1)
        #expect(saved.first?.title == task.title)
    }
    
    @Test
    func deleteTask() {
        // GIVEN
        let (sut, datasource, mapper) = makeSUT()
        let tasks = TaskModel.dummylist(count: 2)
        let task = mapper.toEntity(tasks[0])
        datasource.save(tasks)
        
        // WHEN
        sut.deleteTask(task)
        let result = datasource.load()
        
        // THEN
        #expect(result.count == 1)
        #expect(result[0].id == tasks[1].id)
    }
    
    @Test
    func updateTask() {
        // GIVEN
        let (sut, datasource, mapper) = makeSUT()
        let id = UUID()
        let task = TaskModel.dummy(id: id, title: "Old")
        datasource.save([task])
        let updateTask = mapper.toEntity(TaskModel(id: task.id,
                                                   title: "new",
                                                   isCompleted: task.isCompleted,
                                                   details: task.details,
                                                   endDate: task.endDate))
        
        // WHEN
        sut.updateTask(updateTask)
        let result = datasource.load()
        
        // THEN
        #expect(result.count == 1)
        #expect(result.first?.title == "new")
        #expect(result.first?.id == id)
    }
    
    @Test
    func toggleTask() {
        // GIVEN
        let (sut, datasource, mapper) = makeSUT()
        let task = TaskModel.dummy(isCompleted: false)
        datasource.save([task])
        let taskEntity = mapper.toEntity(task)
        
        // WHEN
        sut.toggleTask(taskEntity)
        let result = datasource.load()
        
        // THEN
        #expect(result.first?.isCompleted == true)
        
        // WHEN
        sut.toggleTask(mapper.toEntity(result[0]))
        let resultSecondTime = datasource.load()
        
        // THEN
        #expect(resultSecondTime.first?.isCompleted == false)

        
    }
    
    private func makeSUT() -> (ModelTaskRepository, TaskModelStorageDataSourceFake, TaskModelMapper) {
        let datasource = TaskModelStorageDataSourceFake()
        let mapper = TaskModelMapper()
        let sut = ModelTaskRepository(taskModelStorageDataSource: datasource, mapper: mapper)
        return (sut, datasource, mapper)
    }
}
