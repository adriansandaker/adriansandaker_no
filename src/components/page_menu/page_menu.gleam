import gleam/bool
import gleam/io
import gleam/list
import lib/utils/url
import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/keyed
import modem

type Page {
  Page(href: String, title: String)
}

const pages = [
  Page("/", "Blog"),
  Page("/about", "About"),
  Page("/contact", "Contact"),
]

pub fn element(attributes: List(Attribute(message))) -> Element(message) {
  element.element("page-nav", attributes, [
    html.nav([], [
      keyed.ul(
        [],
        list.map(pages, fn(page) {
          let assert Ok(current_uri) = modem.initial_uri()
          let current_path = current_uri.path
          let href = page.href

          let is_active_path = href == current_path

          io.print(
            "Active path is "
            <> href
            <> " : "
            <> bool.to_string(is_active_path)
            <> " when current path is "
            <> current_path,
          )
          #(
            page.href,
            html.li([], [
              html.a(
                [
                  attribute.href(page.href),
                  attribute.classes([#("menu__active-item", is_active_path)]),
                ],
                [
                  html.text(page.title),
                ],
              ),
            ]),
          )
        }),
      ),
    ]),
  ])
}
