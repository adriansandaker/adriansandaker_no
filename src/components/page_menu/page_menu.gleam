import gleam/list
import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/keyed

type Page {
  Page(href: String, title: String)
}

const pages = [
  Page("/", "Home"),
  Page("/about", "About"),
  Page("/contact", "Contact"),
]

pub fn element(attributes: List(Attribute(message))) -> Element(message) {
  element.element("page-nav", attributes, [
    html.nav([], [
      keyed.ul(
        [],
        list.map(pages, fn(page) {
          #(
            page.href,
            html.li([], [
              html.a([attribute.href(page.href)], [html.text(page.title)]),
            ]),
          )
        }),
      ),
    ]),
  ])
}
