import Combine
import Foundation

final class TaskDetailViewModel: ObservableObject {
    @Published var title: String = ""
    @Published var description: String = ""
    @Published var endDate: Date = .now
    
    private let addTaskUseCase: AddTaskUseCase
    private let updateTaskUseCase: UpdateTaskUseCase
    private var task: TaskEntity?

    var isEditMode: Bool { task != nil }
    
    init(task: TaskEntity?,
         addTaskUseCase: AddTaskUseCase,
         updateTaskUseCase: UpdateTaskUseCase) {
        if let task = task {
            self.title = task.title
            self.description = task.description ?? ""
            self.endDate = task.endDate ?? .now
        }
        self.addTaskUseCase = addTaskUseCase
        self.updateTaskUseCase = updateTaskUseCase
        self.task = task
    }
    
    func save() {
        guard let saveTask = getTaskEntity() else { return }
        if isEditMode {
            updateTaskUseCase.execute(saveTask)
        } else {
            addTaskUseCase.execute(saveTask)
        }
    }
    
    private func getTaskEntity() -> TaskEntity? {
        TaskEntity(id: task?.id ?? UUID(),
                   title: title,
                   isCompleted: false,
                   description: description,
                   endDate: endDate)
    }
}
