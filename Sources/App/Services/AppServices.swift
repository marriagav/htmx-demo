import Foundation

struct AppServices {
    let todoService: TodoService

    init(db database: Database) {
        todoService = TodoService(database: database)
    }
}
