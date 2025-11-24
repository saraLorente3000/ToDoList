import Testing

@testable import ToDoList

@Suite
struct TaskModelMapperTests {
    
    private let mapper = TaskModelMapper()
    
    @Test
    func modelToEntity() {
        // GIVEN
        let model = TaskModel.dummy()
        
        // WHEN
        let entity = mapper.toEntity(model)
        
        // THEN
        #expect(entity.id == model.id)
        #expect(entity.title == model.title)
        #expect(entity.isCompleted == model.isCompleted)
        #expect(entity.description == model.details)
        #expect(entity.endDate == model.endDate)
    }
    
    @Test
    func entityToModel() {
        // GIVEN
        let entity = TaskEntity.dummy()
        
        // WHEN
        let model = mapper.toModel(entity)
        
        // THEN
        #expect(model.id == entity.id)
        #expect(model.title == entity.title)
        #expect(model.isCompleted == entity.isCompleted)
        #expect(model.details == entity.description)
        #expect(model.endDate == entity.endDate)
    }
}

