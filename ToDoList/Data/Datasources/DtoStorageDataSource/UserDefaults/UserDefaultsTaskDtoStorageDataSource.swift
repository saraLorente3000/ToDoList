import Foundation

final class UserDefaultsTaskDtoStorageDataSource: TaskDtoStorageDataSource {
    private let userDefaults: UserDefaults
    
    // For test
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func load() -> [TaskDto] {
        guard let data = userDefaults.data(forKey: keys.tasksSave.rawValue),
              let tasks = try? JSONDecoder().decode([TaskDto].self, from: data) else {
            return []
        }
        return tasks
    }

    func save(_ tasks: [TaskDto]) {
        guard let data = try? JSONEncoder().encode(tasks) else { return }
        userDefaults.set(data, forKey: keys.tasksSave.rawValue)
    }
}

private extension UserDefaultsTaskDtoStorageDataSource {
    enum keys: String {
        case tasksSave
    }
}
