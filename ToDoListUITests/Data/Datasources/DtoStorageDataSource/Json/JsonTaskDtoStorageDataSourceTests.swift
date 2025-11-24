import Foundation
import Testing

@testable import ToDoList

@Suite
struct JsonTaskDtoStorageDataSourceTests {
    
    private func makeTempFile() -> URL {
        let temp = URL(fileURLWithPath: NSTemporaryDirectory())
        return temp.appending(path: "\(UUID().uuidString).json")
    }
    
    @Test
    func loadEmpty() {
        // GIVEN
        let url = makeTempFile()
        let sut = JsonTaskDtoStorageDataSource(fileURL: url)
        
        // WHEN
        let result = sut.load()
        
        // THEN
        #expect(result.isEmpty)
    }
    
    @Test
    func saveAndLoad() {
        // GIVEN
        let url = makeTempFile()
        let sut = JsonTaskDtoStorageDataSource(fileURL: url)
        let dto = TaskDto.dummy()
        
        // WHEN
        sut.save([dto])
        let result = sut.load()
        
        // THEN
        #expect(result.count == 1)
        #expect(result.first?.title == dto.title)
        #expect(result.first?.id == dto.id)
    }
    
    @Test
    func saveOverwriteExistingContent() {
        // GIVEN
        let url = makeTempFile()
        let sut = JsonTaskDtoStorageDataSource(fileURL: url)
        let firstList = TaskDto.dummylist(count: 4)
        let secondList = TaskDto.dummylist(count: 2)
        
        // WHEN
        sut.save(firstList)
        sut.save(secondList)
        let result = sut.load()
        
        // THEN
        #expect(result.count == 2)
        #expect(result.first?.title == secondList.first?.title)
        #expect(result.first?.id == secondList.first?.id)
    }
    
    @Test
    func loadWhenCorruptedJson() {
        // GIVEN
        let url = makeTempFile()
        try? "not-json".data(using: .utf8)?.write(to: url)
        let sut = JsonTaskDtoStorageDataSource(fileURL: url)
        
        // WHEN
        let result = sut.load()
        
        // THEN
        #expect(result.isEmpty)
    }
}
