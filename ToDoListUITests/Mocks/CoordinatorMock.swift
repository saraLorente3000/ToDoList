import Combine
import SwiftUI

@testable import ToDoList

final class CoordinatorMock: CoordinatorProtocol {
    @Published private(set) var callMakeTaskView = 0
    @Published private(set) var callMakeTaskDetailView = 0
    @Published private(set) var lastTaskPassed: TaskEntity? = nil
    @Published private(set) var didCallOnSave = 0
    private var taskDetailViewModel: TaskDetailViewModel
    private var taskViewModel: TaskViewModel
    
    init() {
        let taskRepository = TaskRepositoryMock()
        taskDetailViewModel = TaskDetailViewModel(task: TaskEntity.dummy(),
                                                  addTaskUseCase: AddTaskUseCase(repository: taskRepository),
                                                  updateTaskUseCase: UpdateTaskUseCase(repository: taskRepository))
        taskViewModel = TaskViewModel(getAllTasksUseCase: GetAllTasksUseCase(repository: taskRepository),
                                      deleteTaskUseCase: DeleteTaskUseCase(repository: taskRepository),
                                      toggleTaskUseCase: ToggleTaskUseCase(repository: taskRepository))
    }
    
    func makeTaskDetailView(task: ToDoList.TaskEntity?, onSave: (() -> Void)?) -> TaskDetailView {
        callMakeTaskDetailView += 1
        lastTaskPassed = task
        if onSave != nil {
            didCallOnSave += 1
        }
        return TaskDetailView(viewModel: taskDetailViewModel, onSave: onSave)
    }
    
    func makeTaskView() -> ToDoList.TaskView {
        callMakeTaskView += 1
        return TaskView(viewModel: taskViewModel)
    }
}

