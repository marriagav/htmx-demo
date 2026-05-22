import Hummingbird
import HummingbirdElementary

struct PagesController: RouteController {
    var services: AppServices

    var path: RouterPath {
        "pages"
    }

    var endpoints: RouteCollection<AppRequestContext> {
        let routes = RouteCollection(context: AppRequestContext.self)

        // Main page
        routes.get("/") { _, _ in
            HTMLResponse {
                MainPage()
            }
        }

        // Controller registry start
        routes
            .addRouteController(TodoPagesController(todoService: services.todoService))
        // Controller registry end

        return routes
    }
}
