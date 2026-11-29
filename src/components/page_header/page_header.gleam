import components/page_menu/page_menu
import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html

pub fn element(attributes: List(Attribute(message))) -> Element(message) {
  let title: String = "AdrianSandaker.no"

  element.element("page-header", attributes, [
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
