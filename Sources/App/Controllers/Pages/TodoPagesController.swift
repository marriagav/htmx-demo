import Hummingbird

struct TodoPagesController: RouteController {
    let todoService: TodoService

    var path: RouterPath {
        "todos"
    }

    var endpoints: RouteCollection<AppRequestContext> {
        let routes = RouteCollection(context: AppRequestContext.self)
        return routes
            .get("/") { _, _ in
                "Hello!"
            }
            .post("/") { _, _ in
                await todoService.pushTodo(.init(id: "test", description: "my test todo"))
                return "Ok"
            }
    }
}
