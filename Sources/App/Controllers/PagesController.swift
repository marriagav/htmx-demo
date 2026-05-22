import Hummingbird

struct PagesController: RouteController {
    var services: AppServices

    var path: RouterPath {
        "pages"
    }

    var endpoints: RouteCollection<AppRequestContext> {
        let routes = RouteCollection(context: AppRequestContext.self)

        // Controller registry start
        routes
            .addRouteController(TodoPagesController(todoService: services.todoService))

        // Controller registry end

        return routes
    }
}
