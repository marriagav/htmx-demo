import Hummingbird

struct TodoApiController: RouteController {
    let todoService: TodoService

    var path: RouterPath {
        "todos"
    }

    var endpoints: RouteCollection<AppRequestContext> {
        let routes = RouteCollection(context: AppRequestContext.self)
        return routes
            .get("/") { _, _ in
                await todoService.getTodos().description
            }
    }
}
