protocol TaskModelStorageDataSource {
    func load() -> [TaskModel]
    func save(_ tasks: [TaskModel])
}
