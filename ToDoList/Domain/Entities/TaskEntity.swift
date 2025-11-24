import Foundation

struct TaskEntity: Identifiable, Equatable {
    let id: UUID
    let title: String
    var isCompleted: Bool
    let description: String?
    let endDate: Date?
}
