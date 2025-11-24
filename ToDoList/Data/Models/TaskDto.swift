import Foundation

struct TaskDto {
    let id: UUID
    let title: String
    var isCompleted: Bool 
    let description: String?
    let endDate: Date?
}

nonisolated extension TaskDto: Codable {}
