import Foundation

@testable import ToDoList

extension TaskDto {
    static func dummy(id: UUID = UUID(),
                      title: String = "Dummy title",
                      isCompleted: Bool = false,
                      description: String = "Dummy description",
                      endDate: Date? = nil) -> TaskDto {
        .init(id: id,
              title: title,
              isCompleted:isCompleted,
              description: description,
              endDate: endDate)
    }
    
    static func dummylist(count: Int) -> [TaskDto] {
        (0..<count).map { index in
                .dummy(title: "Dummy title \(index + 1)",
                       description: "Dummy description \(index + 1)")
        }
    }
}
