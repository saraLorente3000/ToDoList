import Foundation

final class ModelTaskRepository: TaskRepository {
    
    private let taskModelStorageDataSource: TaskModelStorageDataSource
    private let mapper: TaskModelMapper
    
    init(taskModelStorageDataSource: TaskModelStorageDataSource, mapper: TaskModelMapper) {
        self.taskModelStorageDataSource = taskModelStorageDataSource
        self.mapper = mapper
    }
    
    func getTasks() -> [TaskEntity] {
        taskModelStorageDataSource.load().map(mapper.toEntity)
    }
    
    func addTask(_ task: TaskEntity) {
        var models = taskModelStorageDataSource.load()
        let newModel = mapper.toModel(task)
        models.append(newModel)
        taskModelStorageDataSource.save(models)
    }
    
    func deleteTask(_ task: TaskEntity) {
        let models = taskModelStorageDataSource.load()
        let filtered = models.filter { $0.id != task.id }
        taskModelStorageDataSource.save(filtered)
    }
    
    func updateTask(_ task: TaskEntity) {
        var models = taskModelStorageDataSource.load()
        let updated = mapper.toModel(task)
        
        if let index = models.firstIndex(where: { $0.id == task.id }) {
            models[index] = updated
        }
        taskModelStorageDataSource.save(models)
    }
    
    func toggleTask(_ task: TaskEntity) {
        var models = taskModelStorageDataSource.load()
        let updated = mapper.toModel(task)
        updated.isCompleted.toggle()
        
        if let index = models.firstIndex(where: { $0.id == task.id }) {
            models[index] = updated
        }
        taskModelStorageDataSource.save(models)
    }
}
