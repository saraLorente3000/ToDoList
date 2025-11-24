import Foundation

@testable import ToDoList

extension TaskEntity {
    static func dummy(id: UUID = UUID(),
                      title: String = "Dummy title",
                      isCompleted: Bool = false,
                      description: String = "Dummy description",
                      endDate: Date? = nil) -> TaskEntity {
        .init(id: id,
              title: title,
              isCompleted:isCompleted,
              description: description,
              endDate: endDate)
    }
    
    static func dummylist(count: Int) -> [TaskEntity] {
        (0..<count).map { index in
                .dummy(title: "Dummy title \(index + 1)",
                       description: "Dummy description \(index + 1)")
        }
    }
}
