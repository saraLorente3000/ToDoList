import SwiftData
import Testing

@testable import ToDoList

@Suite
@MainActor
struct DataTaskDataSourceTests {
    
    @Test
    func loadEmpty() {
        // GIVEN
        let (sut, _) = makeSUT()
        
        // WHEN
        let result = sut.load()
        
        // THEN
        #expect(result.isEmpty)
    }
    
    @Test
    func saveAndLoad() {
        // GIVEN
        let (sut, _) = makeSUT()
        let tasks = TaskModel.dummylist(count: 2)
        
        // WHEN
        sut.save(tasks)
        let result = sut.load()
        
        // THEN
        #expect(result.count == 2)
        #expect(result.map(\.title).sorted() == ["Dummy title 1", "Dummy title 2"])
    }
    
    @Test
    func saveReplacesExisting() {
        // GIVEN
        let (sut, _) = makeSUT()
        let initialTasks = TaskModel.dummy(title: "old")
        
        // WHEN
        sut.save([initialTasks])
        
        let updatedTasks = TaskModel.dummy(title: "new")
        sut.save([updatedTasks])
        let result = sut.load()
        
        // THEN
        #expect(result.count == 1)
        #expect(result.first?.title == "new")
    }
    
    private func makeSUT() -> (SwiftDataTaskModelStorageDataSource, ModelContext) {
        let container = makeInMemoryContainer()
        let context = ModelContext(container)
        let sut = SwiftDataTaskModelStorageDataSource(context: context)
        return (sut, context)
    }
    
    private func makeInMemoryContainer() -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        return try! ModelContainer(for: TaskModel.self, configurations: config)
    }
}
