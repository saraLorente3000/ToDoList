import Foundation
import Testing

@testable import ToDoList

@Suite
struct UserDefaultsTaskDtoStorageDataSourceTests {
    
    @Test
    func loadReturnEmptyWhenNoSavedData() {
        // GIVEN
        let suite = "test_suite_\(UUID().uuidString)"
        let userDefaults = UserDefaults(suiteName: suite)!
        userDefaults.removePersistentDomain(forName: suite)
        
        let sut = UserDefaultsTaskDtoStorageDataSource(userDefaults: userDefaults)
        
        // WHEN
        let result = sut.load()
        
        // THEN
        #expect(result.isEmpty)
        userDefaults.removePersistentDomain(forName: suite)
    }
    
    @Test
    func saveAndLoad() {
        // GIVEN
        let suite = "test_suite_\(UUID().uuidString)"
        let userDefaults = UserDefaults(suiteName: suite)!
        userDefaults.removePersistentDomain(forName: suite)
        
        let sut = UserDefaultsTaskDtoStorageDataSource(userDefaults: userDefaults)
        
        let tasks = TaskDto.dummylist(count: 3)
        
        // WHEN
        sut.save(tasks)
        let loaded = sut.load()
        
        // THEN
        #expect(tasks.count == loaded.count)
        userDefaults.removePersistentDomain(forName: suite)
    }
}
