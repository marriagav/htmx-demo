import Elementary
import ElementaryHTMX
import Foundation

struct ItemList: HTML {
    let todos: [Todo]

    var body: some HTML<HTMLTag.div> {
        div(.id("list")) {
            h4 { "Items" }
            p { "Count: \(todos.count)" }

            ul {
                ForEach(todos.enumerated()) { _, item in
                    li {
                        item.id
                        " - "
                        item.description
                    }
                }
            }
        }
    }
}
