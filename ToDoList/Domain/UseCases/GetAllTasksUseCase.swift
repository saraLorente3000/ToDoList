final class GetAllTasksUseCase {
    private let repository: TaskRepository
    init(repository: TaskRepository) {
        self.repository = repository
    }
    
    func execute() -> [TaskEntity] {
        repository.getTasks()
    }
}
