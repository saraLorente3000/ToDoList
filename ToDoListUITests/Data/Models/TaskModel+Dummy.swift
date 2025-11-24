import Foundation

@testable import ToDoList

extension TaskModel {
    static func dummy(id: UUID = UUID(),
                      title: String = "Dummy title",
                      isCompleted: Bool = false,
                      details: String = "Dummy description",
                      endDate: Date? = nil) -> TaskModel {
        .init(id: id,
              title: title,
              isCompleted:isCompleted,
              details: details,
              endDate: endDate)
    }
    
    static func dummylist(count: Int) -> [TaskModel] {
        (0..<count).map { index in
                .dummy(title: "Dummy title \(index + 1)",
                       details: "Dummy description \(index + 1)")
        }
    }
}
