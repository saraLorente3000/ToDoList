import SwiftUI

protocol CoordinatorProtocol: ObservableObject {
    func makeTaskDetailView(task: TaskEntity?,
                            onSave: (() -> Void)?) -> TaskDetailView
    func makeTaskView() -> TaskView
}
