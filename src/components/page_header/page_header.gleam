import components/page_menu/page_menu
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

pub fn element() -> Element(message) {
  element.element("page-header", [], [
    html.header([], [
      html.h1([], [
        html.a([attribute.href("/")], [
          html.text("AdrianSandaker"),
          html.span([attribute.class("darkened-tld")], [html.text(".no")]),
        ]),
      ]),
      html.div([], [page_menu.element([])]),
    ]),
  ])
}
