import Foundation
import Testing

@testable import ToDoList

@Suite
struct LocalTaskRepositoryTests {
    
    private func makeSut(initial: [TaskDto] = []) -> (DtoTaskRepository, TaskDtoStorageDataSourceFake) {
        let dataSource = TaskDtoStorageDataSourceFake()
        dataSource.stored = initial
        let mapper = TaskDtoMapper()
        let sut = DtoTaskRepository(taskDtoStorageDataSource: dataSource,
                                    mapper: mapper)
        return (sut, dataSource)
    }
    
    // MARK: Get tasks
    @Test
    func getTaskReturnMappedEntities() {
        // GIVEN
        let dto = TaskDto.dummy()
        let (sut, _) = makeSut(initial: [dto])
        
        // WHEN
        let tasks = sut.getTasks()
        
        // THEN
        #expect(tasks.count == 1)
        #expect(tasks[0].id == dto.id)
        #expect(tasks[0].title == dto.title)
        #expect(tasks[0].isCompleted == dto.isCompleted)
    }
    
    // MARK: Add tasks
    @Test
    func addTaskSaveNewDto() {
        // GIVEN
        let entity = TaskEntity.dummy()
        let (sut, dataSource) = makeSut()
        
        // WHEN
        sut.addTask(entity)
        
        // THEN
        #expect(dataSource.stored.count == 1)

        let saved = dataSource.stored[0]
        #expect(saved.id == entity.id)
        #expect(saved.title == entity.title)
        #expect(saved.isCompleted == entity.isCompleted)
    }
    
    // MARK: Delete tasks
    @Test
    func deleteTask() {
        // GIVEN
        let id = UUID()
        let task1 = TaskDto.dummy(id: id)
        let task2 = TaskDto.dummy()
        let (sut, dataSource) = makeSut(initial: [task1, task2])
        
        // WHEN
        sut.deleteTask(.dummy(id: id))
        
        // THEN
        #expect(dataSource.stored.count == 1)
        #expect(dataSource.stored[0].id == task2.id)
    }
    
    // MARK: Update tasks
    @Test
    func updateTaskReplacesExistingDto() {
        // GIVEN
        let id = UUID()
        let oldTask = TaskDto.dummy(id: id, title: "old")
        let newTask = TaskEntity.dummy(id: id, title: "new")
        let (sut, dataSource) = makeSut(initial: [oldTask])
        
        // WHEN
        sut.updateTask(newTask)
        
        // THEN
        #expect(dataSource.stored[0].title == "new")
    }
    
    // MARK: Toogle tasks
    @Test
    func toogleTaskIsCompleted() {
        // GIVEN
        let id = UUID()
        let dto = TaskDto.dummy(id: id, isCompleted: false)
        let (sut, dataSource) = makeSut(initial: [dto])
        
        // WHEN
        sut.toggleTask(.dummy(id: id))
        
        // THEN
        #expect(dataSource.stored[0].isCompleted == true)
    }
}

