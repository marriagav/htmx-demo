import Foundation
import Hummingbird
import HummingbirdElementary

struct TodoPagesController: RouteController {
    let todoService: TodoService

    var path: RouterPath {
        "todos"
    }

    var endpoints: RouteCollection<AppRequestContext> {
        let routes = RouteCollection(context: AppRequestContext.self)
        return routes
            .get("/") { _, _ in
                let todos = await todoService.getTodos()
                return HTMLResponse {
                    ItemList(todos: todos)
                }
            }
            .post("/") { _, _ in
                await todoService.pushTodo(.init(id: "test", description: "my test todo"))
                let todos = await todoService.getTodos()
                return HTMLResponse {
                    ItemList(todos: todos)
                }
            }
    }
}
