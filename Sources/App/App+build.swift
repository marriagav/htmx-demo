import Configuration
import Hummingbird
import Logging

/// Request context used by application
typealias AppRequestContext = BasicRequestContext

///  Build application
/// - Parameter reader: configuration reader
func buildApplication(reader: ConfigReader) async throws -> some ApplicationProtocol {
    let logger = {
        var logger = Logger(label: "htmx-demo")
        logger.logLevel = reader.string(forKey: "log.level", as: Logger.Level.self, default: .info)
        return logger
    }()
    let router = try buildRouter()
    return Application(
        router: router,
        configuration: ApplicationConfiguration(reader: reader.scoped(to: "http")),
        logger: logger
    )
}

/// Build router
func buildRouter() throws -> Router<AppRequestContext> {
    let database = Database()
    let services = AppServices(
        db: database
    )

    let router = Router(context: AppRequestContext.self)
    // Add middleware
    router.addMiddleware {
        // logging middleware
        LogRequestsMiddleware(.info)
    }

    let routes = RouteCollection(context: AppRequestContext.self)
    routes.addRouteController(ApiController(services: services))
    routes.addRouteController(PagesController(services: services))

    router.addRoutes(routes)

    router.addMiddleware {
        FileMiddleware(searchForIndexHtml: true)
    }

    return router
}
