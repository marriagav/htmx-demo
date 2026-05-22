import Foundation

actor Database {
    var todos = [Todo]()

    func pushTodo(_ todo: Todo) {
        todos.append(todo)
    }
}
