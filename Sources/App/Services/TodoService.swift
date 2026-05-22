import Foundation

struct TodoService {
    private let database: Database

    init(database: Database) {
        self.database = database
    }

    func getTodos() async -> [Todo] {
        await database.todos
    }

    func pushTodo(_ todo: Todo) async {
        await database.pushTodo(todo)
    }
}
