import Foundation

final class JsonTaskDtoStorageDataSource: TaskDtoStorageDataSource {
    private let fileURL: URL
    
    init(fileURL: URL = JsonTaskDtoStorageDataSource.defaultFileURL) {
        self.fileURL = fileURL
    }
    
    private static let fileName = "tasks.json"
    
    private static var defaultFileURL: URL {
        if let folder = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first {
            return folder.appendingPathComponent(fileName)
        } else {
            return URL(fileURLWithPath: NSTemporaryDirectory())
                .appendingPathComponent(fileName)
        }
    }
    
    func load() -> [TaskDto] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }
        let data = try? Data(contentsOf: fileURL)
        return (try? JSONDecoder().decode([TaskDto].self, from: data ?? Data())) ?? []
    }
    
    func save(_ tasks: [TaskDto]) {
        let data = try? JSONEncoder().encode(tasks)
        try? data?.write(to: fileURL, options: .atomicWrite)
    }
}
