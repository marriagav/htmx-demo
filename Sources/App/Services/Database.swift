import Foundation

@MainActor
public final class Database {
    var todos = [Todo]()

    public func pushTodo(_ todo: Todo) {
        todos.append(todo)
    }
}
