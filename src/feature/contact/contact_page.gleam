import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html
import state

pub fn element(state: state.State) -> Element(message) {
  element.element("page-contact", [], [
    html.main([], [html.text("This is Contact")]),
  ])
}
