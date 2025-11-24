import Combine
import CoreData
import Foundation
import SwiftData
import SwiftUI

class Coordinator: CoordinatorProtocol {
    private let getAllTasksUseCase: GetAllTasksUseCase
    private let addTaskUseCase: AddTaskUseCase
    private let updateTaskUseCase: UpdateTaskUseCase
    private let deleteTaskUseCase: DeleteTaskUseCase
    private let toggleTaskUseCase: ToggleTaskUseCase
    
    init(getAllTasksUseCase: GetAllTasksUseCase,
         addTaskUseCase: AddTaskUseCase,
         updateTaskUseCase: UpdateTaskUseCase,
         deleteTaskUseCase: DeleteTaskUseCase,
         toggleTaskUseCase: ToggleTaskUseCase) {
        self.getAllTasksUseCase = getAllTasksUseCase
        self.addTaskUseCase = addTaskUseCase
        self.updateTaskUseCase = updateTaskUseCase
        self.deleteTaskUseCase = deleteTaskUseCase
        self.toggleTaskUseCase = toggleTaskUseCase
    }

    private func makeTaskViewModel() -> TaskViewModel {
        TaskViewModel(getAllTasksUseCase: getAllTasksUseCase,
                      deleteTaskUseCase: deleteTaskUseCase,
                      toggleTaskUseCase: toggleTaskUseCase)
    }
    
    func makeTaskView() -> TaskView {
        TaskView(viewModel: makeTaskViewModel())
    }
    
    private func makeTaskDetailViewModel(task: TaskEntity?) -> TaskDetailViewModel {
        TaskDetailViewModel(task: task, addTaskUseCase: addTaskUseCase, updateTaskUseCase: updateTaskUseCase)
    }
    
    func makeTaskDetailView(task: TaskEntity?, onSave: (() -> Void)? = nil) -> TaskDetailView {
        TaskDetailView(viewModel: makeTaskDetailViewModel(task: task), onSave: onSave)
    }
}

extension Coordinator {
    enum TaskDataSourceType {
        case json
        case swiftData(ModelContext)
        case userDefaults
    }
}

extension Coordinator {
    static func live(using dataSource: TaskDataSourceType) -> Coordinator {
        let repository: TaskRepository
        
        switch dataSource {
        case .json:
            repository = DtoTaskRepository(taskDtoStorageDataSource: JsonTaskDtoStorageDataSource(), mapper: TaskDtoMapper())
        case .swiftData(let context):
            repository = ModelTaskRepository(taskModelStorageDataSource: SwiftDataTaskModelStorageDataSource(context: context),
                                             mapper: TaskModelMapper())
        case .userDefaults:
            repository = DtoTaskRepository(taskDtoStorageDataSource: UserDefaultsTaskDtoStorageDataSource(), mapper: TaskDtoMapper())
        }
        return Coordinator(getAllTasksUseCase: GetAllTasksUseCase(repository: repository),
                           addTaskUseCase: AddTaskUseCase(repository: repository),
                           updateTaskUseCase: UpdateTaskUseCase(repository: repository),
                           deleteTaskUseCase: DeleteTaskUseCase(repository: repository),
                           toggleTaskUseCase: ToggleTaskUseCase(repository: repository))
    }
}
