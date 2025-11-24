import SwiftUI

struct TaskView: View {
    @StateObject private var viewModel: TaskViewModel
    @State private var isNavigationToNewTask = false
    @EnvironmentObject var coordinator: Coordinator
    
    init(viewModel: TaskViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
            NavigationStack {
                ZStack(alignment: .bottomTrailing) {
                    List {
                        ForEach(viewModel.tasks) { task in
                            TaskRowView(task: task,
                                        onToogle: { toogleTask(task: task) },
                                        onDelete: { deleteTask(task: task) },
                                        destination: goTaskDetailView(task: task))
                        }
                    }
                    .listStyle(.plain)

                    makeFloatingButton(systemImage: "plus",
                                       backgroundImage: Color.blue) {
                        isNavigationToNewTask = true
                    }.navigationDestination(isPresented: $isNavigationToNewTask) {
                        goTaskDetailView()
                    }
                }
                .accessibilityElement(children: .contain)
                .navigationTitle(Text(String(localized: "taskView_title")))
                .accessibilityAddTraits(.isHeader)
                .navigationBarTitleDisplayMode(.large)
            }.onAppear {
                viewModel.getTasks()
            }
        }
    
    private func makeFloatingButton(systemImage: String,
                                    backgroundImage: Color,
                                    action: @escaping () -> Void) -> some View {
        HStack {
            Spacer()
            Button(action: action) {
                Image(systemName: systemImage)
                    .font(.system(size: 24))
                    .foregroundColor(.white)
                    .padding()
                    .background(backgroundImage)
                    .clipShape(Circle())
                    .shadow(radius: 4)
            }
            .padding(.trailing, 24)
            .padding(.bottom, 24)
            .accessibleButton(label: "accessibility.add_task_label",
                              hint: "accessibility.add_task_hint",
                              sortPriority: -1)
        }
    }
    
    private func goTaskDetailView(task: TaskEntity? = nil) -> some View {
        coordinator.makeTaskDetailView(task: task, onSave: {
            viewModel.getTasks()
            UIAccessibility.post(notification: .announcement,
                                 argument: task == nil ? String(localized: "accessibility.new_task_opened") :
                                    String(localized: "accessibility.edit_task_opened"))
        })
    }
    
    private func toogleTask(task: TaskEntity) {
        viewModel.toggleTask(task)
        viewModel.getTasks()
        UIAccessibility.post(notification: .announcement,
                             argument: task.isCompleted ?
                             String(localized: "accessibility.taskView_announcement_task_not_completed") :
                                String(localized: "accessibility.taskView_announcement_task_completed"))
    }
    
    private func deleteTask(task: TaskEntity) {
        viewModel.deleteTask(task)
        viewModel.getTasks()
        UIAccessibility.post(notification: .announcement,
                             argument: String(localized: ("accessibility.taskView_announcement_task_deleted")))
    }
}
