import lustre/element
import lustre/element/html

pub fn element() {
  let message = "Made witn ❤ by yours truly."
  element.element("page-footer", [], [
    html.footer([], [html.p([], [html.text(message)])]),
  ])
}
