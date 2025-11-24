import Testing

@testable import ToDoList

@Suite
struct TaskMapperTests {
    
    @Test
    func dtoToEntityMapsCorrectly() {
        // GIVEN
        let dto = TaskDto.dummy()
        let sut = TaskDtoMapper()
        
        // WHEN
        let entity = sut.toEntity(dto)
        
        // THEN
        #expect(entity.id == dto.id)
        #expect(entity.title == dto.title)
        #expect(entity.isCompleted == dto.isCompleted)
    }
    
    @Test
    func entityToDtoMapsCorrectly() {
        // GIVEN
        let entity = TaskEntity.dummy()
        let sut = TaskDtoMapper()
        
        // WHEN
        let dto = sut.toDto(entity)
        
        // THEN
        #expect(dto.id == entity.id)
        #expect(dto.title == entity.title)
        #expect(dto.isCompleted == entity.isCompleted)
    }
}

