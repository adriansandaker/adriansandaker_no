import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html
import model

pub fn element(_model: model.Model) -> Element(message) {
  element.element("page-about", [], [
    html.main([], [
      html.section([attribute.class("about-page")], [
        html.p([], [
          html.text("Hello there."),
        ]),
        html.p([], [
          html.text(
            "I am a software developer from Norway. I was born in 1990, I'm part danish, and I currently live in Oslo. I hold a master's degree in applied computer science from Østfold University College.",
          ),
        ]),
        html.p([], [
          html.text(
            "I am also a long time hobbyist music producer, and even though I rarely get much time these days, I love being creative and working on new ideas whenever I find a spare moment.",
          ),
        ]),
        html.p([], [
          html.text(
            "For more information, feel free to check out the links in the page footer.",
          ),
        ]),
        html.p([], [
          html.text("Thank you for stopping by. I am happy that you did."),
        ]),
      ]),
    ]),
  ])
}
