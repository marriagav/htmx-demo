import Hummingbird

struct ApiController: RouteController {
    var services: AppServices

    var path: RouterPath {
        "api"
    }

    var endpoints: RouteCollection<AppRequestContext> {
        let routes = RouteCollection(context: AppRequestContext.self)

        // Controller registry start
        routes
            .addRouteController(TodoApiController(todoService: services.todoService))

        // Controller registry end

        return routes
    }
}
