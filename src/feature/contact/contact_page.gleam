import lustre/element.{type Element}
import lustre/element/html
import model

pub fn element(_model: model.Model) -> Element(message) {
  element.element("page-contact", [], [
    html.main([], [
      html.section([], [
        html.p([], [
          html.text(
            "Should you need to contact me directly, feel free to send me an email.",
          ),
        ]),
        html.p([], [
          html.text("My email is adrian dot sandaker at gmail dot com"),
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
