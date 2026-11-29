import lustre/attribute.{type Attribute}
import lustre/element.{type Element}
import lustre/element/html
import state

pub fn element(state: state.State) -> Element(message) {
  element.element("page-contact", [], [
    html.main([], [
      html.section([], [
        html.p([], [
          html.text(
            "Should you need to contact me directly, feel free to send me an email.",
          ),
        ]),
        html.p([], [
          html.text(
            "My email is: [my first name] + [dot] + [my last name] + [at] + [gmail] + [dot] + [com].",
          ),
        ]),
        html.p([], [
          html.text("Excuse the little riddle."),
        ]),
      ]),
    ]),
  ])
}
