import Foundation
import SwiftData

@Model
final class TaskModel {
    @Attribute(.unique) var id: UUID
    var title: String
    var isCompleted: Bool
    var details: String?
    var endDate: Date?
    
    init(id: UUID, title: String, isCompleted: Bool, details: String? = nil, endDate: Date? = nil) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.details = details
        self.endDate = endDate
    }
}
