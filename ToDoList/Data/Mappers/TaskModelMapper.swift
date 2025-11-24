import Foundation

struct TaskModelMapper {
    
    func toEntity(_ model: TaskModel) -> TaskEntity {
        TaskEntity(id: model.id,
                   title: model.title,
                   isCompleted: model.isCompleted,
                   description: model.details,
                   endDate: model.endDate)
    }
    
    func toModel(_ entity: TaskEntity) -> TaskModel {
        TaskModel(id: entity.id,
                  title: entity.title,
                  isCompleted: entity.isCompleted,
                  details: entity.description,
                  endDate: entity.endDate)
    }
}
