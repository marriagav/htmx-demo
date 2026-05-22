import Hummingbird

extension RouteCollection {
    func addRouteController(_ controller: some RouteController<Context>) {
        group(controller.path)
            .addRoutes(controller.endpoints)
    }
}

protocol RouteController<Context> {
    associatedtype Context: RequestContext
    var endpoints: RouteCollection<Context> { get }
    var path: RouterPath { get }
}
