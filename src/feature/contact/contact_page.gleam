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
            "My email is just my first and last name separated by dots, and its using that extremely common email service run by Google.",
          ),
        ]),
        html.p([], [
          html.text(
            "Or, click the social links on the bottom and contact me on a platform of your choice.",
          ),
        ]),
      ]),
    ]),
  ])
}
