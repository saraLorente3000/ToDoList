import Foundation

struct TaskDtoMapper {
    func toEntity(_ dto: TaskDto) -> TaskEntity {
        .init(id: dto.id,
              title: dto.title,
              isCompleted: dto.isCompleted,
              description: dto.description,
              endDate: dto.endDate)
    }
    
    func toDto(_ entity: TaskEntity) -> TaskDto {
        .init(id: entity.id,
              title: entity.title,
              isCompleted: entity.isCompleted,
              description: entity.description,
              endDate: entity.endDate)
    }
}
