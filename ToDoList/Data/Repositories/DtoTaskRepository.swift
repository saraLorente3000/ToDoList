import Foundation

final class DtoTaskRepository: TaskRepository {
    private let taskDtoStorageDataSource: TaskDtoStorageDataSource
    private let mapper: TaskDtoMapper

    init(taskDtoStorageDataSource: TaskDtoStorageDataSource, mapper: TaskDtoMapper) {
        self.taskDtoStorageDataSource = taskDtoStorageDataSource
        self.mapper = mapper
    }

    func getTasks() -> [TaskEntity] {
        taskDtoStorageDataSource.load().map(mapper.toEntity)
    }

    func addTask(_ task: TaskEntity) {
        var dtos = taskDtoStorageDataSource.load()
        let newTask = mapper.toDto(task)
        dtos.append(newTask)
        taskDtoStorageDataSource.save(dtos)
    }

    func deleteTask(_ task: TaskEntity) {
        var dtos = taskDtoStorageDataSource.load()
        dtos.removeAll { $0.id == task.id }
        taskDtoStorageDataSource.save(dtos)
    }

    func updateTask(_ task: TaskEntity) {
        var dtos = taskDtoStorageDataSource.load()
        guard let index = dtos.firstIndex(where: { $0.id == task.id })
        else { return }
        dtos[index] = mapper.toDto(task)
        taskDtoStorageDataSource.save(dtos)
    }

    func toggleTask(_ task: TaskEntity) {
        var dtos = taskDtoStorageDataSource.load()
        guard let index = dtos.firstIndex(where: { $0.id == task.id })
        else { return }
        dtos[index].isCompleted.toggle()
        taskDtoStorageDataSource.save(dtos)
    }
}
