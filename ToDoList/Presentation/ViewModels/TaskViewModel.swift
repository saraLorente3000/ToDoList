import Combine
import Foundation

final class TaskViewModel: ObservableObject {
    @Published var tasks: [TaskEntity] = []
    
    private let getAllTasksUseCase: GetAllTasksUseCase
    private let deleteTaskUseCase: DeleteTaskUseCase
    private let toggleTaskUseCase: ToggleTaskUseCase
    
    init(getAllTasksUseCase: GetAllTasksUseCase,
         deleteTaskUseCase: DeleteTaskUseCase,
         toggleTaskUseCase: ToggleTaskUseCase) {
        self.getAllTasksUseCase = getAllTasksUseCase
        self.deleteTaskUseCase = deleteTaskUseCase
        self.toggleTaskUseCase = toggleTaskUseCase
    }
    
    @MainActor
    func getTasks() {
        tasks = self.getAllTasksUseCase.execute()
    }
    
    func deleteTask(_ task: TaskEntity) {
        deleteTaskUseCase.execute(task)
    }
    
    func toggleTask(_ task: TaskEntity) {
        toggleTaskUseCase.execute(task)
    }
}
