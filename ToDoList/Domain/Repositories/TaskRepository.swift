protocol TaskRepository {
    func getTasks() -> [TaskEntity]
    func addTask(_ task: TaskEntity) 
    func deleteTask(_ task: TaskEntity)
    func updateTask(_ task: TaskEntity)
    func toggleTask(_ task: TaskEntity)
}
