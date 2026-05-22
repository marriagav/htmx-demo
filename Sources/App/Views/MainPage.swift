import Elementary
import ElementaryHTMX
import Foundation

struct MainPage: HTMLDocument {
    var title: String {
        "Simple todo app"
    }

    var head: some HTML {
        meta(.charset(.utf8))
        Elementary.title {
            "Simple todo app"
        }
        link(.rel(.stylesheet), .href("/styles.css"))
        script(
            .src("https://cdn.jsdelivr.net/npm/htmx.org@2.0.10/dist/htmx.min.js"),
            .integrity("sha384-H5SrcfygHmAuTDZphMHqBJLc3FhssKjG7w/CeCpFReSfwBWDTKpkzPP8c+cLsK+V"),
            .crossorigin(.anonymous)
        ) {}
    }

    var body: some HTML {
        main(.class("container")) {
            button(
                .id("addtodo"),
                .hx.post(
                    "/pages/todos"
                ),
                .hx.swap(.none)
            ) {
                "Create todo"
            }
            div(
                .hx.get(
                    "/pages/todos"
                ),
                .hx.swap(
                    .innerHTML
                ),
                .hx.trigger(
                    .event(.click)
                        .from("#addtodo")
                )
            ) {}
        }
    }
}
