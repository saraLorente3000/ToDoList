final class UpdateTaskUseCase {
    private let repository: TaskRepository
    
    init(repository: TaskRepository) {
        self.repository = repository
    }
    
    func execute(_ task: TaskEntity) {
        repository.updateTask(task)
    }
}
