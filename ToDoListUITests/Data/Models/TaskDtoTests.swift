import Foundation
import Testing

@testable import ToDoList

@Suite
struct TaskDtoTests {
    
    @Test
    func decodesValidJson() throws {
        // GIVEN
        let json = """
            {
                "id": "00000000-0000-0000-0000-000000000001",
                "title": "Title",
                "isCompleted": true,
                "description": "Description",
                "endDate": "2024-05-20T10:00:00Z"
            }
            """.data(using: .utf8)!
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        // WHEN
        let dto = try decoder.decode(TaskDto.self, from: json)
        
        // THEN
        #expect(dto.isCompleted == true)
        #expect(dto.id.uuidString == "00000000-0000-0000-0000-000000000001")
        #expect(dto.title == "Title")
    }
    
    @Test
    func encodesValidJson() throws {
        // GIVEN
        let dto = TaskDto(id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
                          title: "Title",
                          isCompleted: true,
                          description: "Description",
                          endDate: nil)
        
        // WHEN
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let data = try encoder.encode(dto)
        let json = String(data: data, encoding: .utf8)!
        
        // THEN
        #expect(json.contains("\"title\" : \"Title\""))
        #expect(json.contains("\"isCompleted\" : true"))
        #expect(json.contains("\"description\" : \"Description\""))
    }
}

