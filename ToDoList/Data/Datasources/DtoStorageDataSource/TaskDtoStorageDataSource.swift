protocol TaskDtoStorageDataSource {
    func load() -> [TaskDto]
    func save(_ tasks: [TaskDto])
}
