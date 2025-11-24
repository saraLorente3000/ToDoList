import SwiftUI

struct TaskRowView<Destination: View>: View {
    var task: TaskEntity
    var onToogle: () -> Void
    var onDelete: () -> Void
    var destination: Destination
    
    var body: some View {
        HStack {
            getToogle()
            NavigationLink(destination: destination) {
                Text(task.title)
                    .font(.system(size: 18))
                    .foregroundColor(task.isCompleted ? . gray : .primary)
                    .strikethrough(task.isCompleted)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(task.title)
            Spacer()
        }
        .shadow(color: .black.opacity(0.06), radius: 3, x: 0, y: 2)
        .padding(.horizontal)
        .frame(height: 20)
        .cornerRadius(12)
        .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
        .listRowSeparator(.hidden)
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            getButtonDelete()
        }
        .accessibilityAddTraits(.isButton)
        .accessibilitySortPriority(1)
    }
    
    private func getToogle() -> some View {
        Button {
            onToogle()
        } label: {
            Image(systemName: task.isCompleted ? "checkmark.square.fill" : "square")
                .font(.system(size: 18))
                .foregroundColor(task.isCompleted ? .green : .gray)
        }
        .buttonStyle(.plain)
        .accessibleButton(label: task.isCompleted ?
                           "accessibility.taskView_mark_task" :
                           "accessibility.taskView_unmark_task",
                          hint: "accessibility.toogle_task_hint",
                          value: task.isCompleted ?
                           String(localized: "accessibility.taskView_completed") :
                           String(localized: "accessibility.taskView_no_completed"))
    }
    
    private func getButtonDelete() -> some View {
        Button(role: .destructive) {
            withAnimation {
               onDelete()
            }
        } label: {
            Label(String(localized: "taskView_button_delete"), systemImage: "trash")
        }
        .accessibleButton(label: "accessibility.taskView_delete_task")
    }
}
