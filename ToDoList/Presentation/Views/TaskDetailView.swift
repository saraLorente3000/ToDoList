import SwiftUI

struct TaskDetailView: View {
    @StateObject private var viewModel: TaskDetailViewModel
    @Environment(\.dismiss) private var dismiss
    var onSave: (() -> Void)?
    var isFormValid: Bool {
        !viewModel.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    init(viewModel: TaskDetailViewModel, onSave: (() -> Void)? = nil) {
        _viewModel = StateObject(wrappedValue: viewModel)
        self.onSave = onSave
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 20) {
                    getFields()
                    Spacer()
                    getButton()
                }
                .background(Color(UIColor.systemGroupedBackground))
            }
        }
        .navigationTitle(Text(viewModel.isEditMode ?
                               String(localized: "taskViewDetail_edit_task") :
                                  String(localized: "taskViewDetail_new_task")))
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            getToolbarContent()
        }
    }
    
    private func getFields() -> some View {
        VStack(alignment: .leading, spacing: 16) {
            TextField(String(localized: "taskViewDetail_field_title"),
                      text: $viewModel.title)
            .textFieldStyle(.roundedBorder)
            .accessibleField(label: "taskViewDetail_title_label",
                             hint: "taskViewDetail_title_hint",
                             value: viewModel.title.isEmpty ?
                                    String(localized: "taskViewDetail_accessibility_title_empty") :
                                    viewModel.title,
                             sortPriority: -1)

            TextField(String(localized: "taskViewDetail_field_description"),
                      text: $viewModel.description, axis: .vertical)
            .lineLimit(3...6)
            .textFieldStyle(.roundedBorder)
            .accessibleField(label: "taskViewDetail_description_label",
                             hint: "taskViewDetail_description_hint",
                             value: viewModel.description.isEmpty ?
                             String(localized: "taskViewDetail_accessibility_description_empty") :
                                    viewModel.description,
                             sortPriority: -2)

            HStack {
                Text(String(localized: "taskViewDetail_field_expiration_date"))
                Spacer()
                DatePicker("", selection: $viewModel.endDate, displayedComponents: .date)
                    .labelsHidden()
            }
            .accessibilityElement(children: .combine)
            .accessibleField(label: "taskViewDetail_accessibility_expiration_date_label",
                                  hint: "taskViewDetail_accessibility_expiration_date_hint",
                                  value: viewModel.endDate.formatted(date: .abbreviated, time: .omitted),
                                  sortPriority: -3)
        }
        .padding()
    }
    
    private func getButton() -> some View {
        Button {
            viewModel.save()
            onSave?()
            dismiss()
        } label: {
            Text(viewModel.isEditMode ?
                 String(localized: "taskViewDetail_button_save") :
                    String(localized: "taskViewDetail_button_create_task"))
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
        .padding([.leading, .trailing, .bottom])
        .disabled(!isFormValid)
        .accessibleButton(label: viewModel.isEditMode ?
                                 "taskViewDetail_accessibility_save_label" :
                                 "taskViewDetail_accessibility_create_label",
                          hint: viewModel.isEditMode ?
                                "taskViewDetail_accessibility_save_hint" :
                                "taskViewDetail_accessibility_create_hint",
                          sortPriority: -4)
    }
    
    private func getToolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title)
            }
            .accessibleField(label: "taskViewDetail_accessibility_cancel_label",
                              hint: "taskViewDetail_accessibility_cancel_hint",
                              sortPriority: 0)
        }
    }
}
