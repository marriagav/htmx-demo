import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import Testing

@testable import App

@Suite
struct TodoServiceTests {
    @Test
    func emptyByDefault() async {
        let db = Database()
        let service = TodoService(database: db)
        let todos = await service.getTodos()
        #expect(todos.isEmpty)
    }

    @Test
    func pushAndRetrieve() async {
        let db = Database()
        let service = TodoService(database: db)
        await service.pushTodo(Todo(id: "1", description: "Buy milk"))
        let todos = await service.getTodos()
        #expect(todos.count == 1)
        #expect(todos[0].id == "1")
        #expect(todos[0].description == "Buy milk")
    }

    @Test
    func pushMultiple() async {
        let db = Database()
        let service = TodoService(database: db)
        await service.pushTodo(Todo(id: "1", description: "First"))
        await service.pushTodo(Todo(id: "2", description: "Second"))
        await service.pushTodo(Todo(id: "3", description: "Third"))
        let todos = await service.getTodos()
        #expect(todos.count == 3)
        #expect(todos[0].id == "1")
        #expect(todos[2].id == "3")
    }
}

@Suite
struct HTTPIntegrationTests {
    let baseURL: String

    init() {
        let port = ProcessInfo.processInfo.environment["TEST_PORT"] ?? "8080"
        baseURL = "http://127.0.0.1:\(port)"
    }

    @Test
    func getMainPage() async throws {
        let (data, response) = try await URLSession.shared.data(from: URL(string: "\(baseURL)/pages/")!)
        let httpResponse = try #require(response as? HTTPURLResponse)
        #expect(httpResponse.statusCode == 200)
        let body = String(data: data, encoding: .utf8) ?? ""
        #expect(body.contains("Simple todo app"))
        #expect(body.contains("htmx.org"))
        #expect(body.contains("styles.css"))
    }

    @Test
    func getTodosReturnsHTML() async throws {
        let (data, response) = try await URLSession.shared.data(from: URL(string: "\(baseURL)/pages/todos")!)
        let httpResponse = try #require(response as? HTTPURLResponse)
        #expect(httpResponse.statusCode == 200)
        let body = String(data: data, encoding: .utf8) ?? ""
        #expect(body.contains("Items"))
        #expect(body.contains("Count:"))
    }

    @Test
    func postTodoCreatesTodo() async throws {
        var request = URLRequest(url: URL(string: "\(baseURL)/pages/todos")!)
        request.httpMethod = "POST"
        let (data, response) = try await URLSession.shared.data(for: request)
        let httpResponse = try #require(response as? HTTPURLResponse)
        #expect(httpResponse.statusCode == 200)
        let body = String(data: data, encoding: .utf8) ?? ""
        #expect(body.contains("test"))
        #expect(body.contains("my test todo"))
    }

    @Test
    func getApiTodos() async throws {
        let (_, response) = try await URLSession.shared.data(from: URL(string: "\(baseURL)/api/todos")!)
        let httpResponse = try #require(response as? HTTPURLResponse)
        #expect(httpResponse.statusCode == 200)
    }

    @Test
    func staticFileServing() async throws {
        let (data, response) = try await URLSession.shared.data(from: URL(string: "\(baseURL)/styles.css")!)
        let httpResponse = try #require(response as? HTTPURLResponse)
        #expect(httpResponse.statusCode == 200)
        let body = String(data: data, encoding: .utf8) ?? ""
        #expect(body.contains("font-family"))
    }
}
