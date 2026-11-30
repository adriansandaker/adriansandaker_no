import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html
import state

pub fn element(_state: state.State) -> Element(message) {
  element.element("page-about", [], [
    html.main([], [
      html.section([attribute.class("about-page")], [
        html.p([], [
          html.text("Hello there."),
        ]),
        html.p([], [
          html.text(
            "I am a developer from Norway. I was born in 1990, I'm part danish, and I currently live in Oslo. I hold a master's degree in applied computer science from Østfold University College. ",
          ),
        ]),
        html.p([], [
          html.text(
            "In my day to day job you'll mostly find me doing frontend work, but I also enjoy tinkering with backend and devops technologies. I also like to dabble in AR and VR technologies on my spare time, mainly focusing on WebXR these days.",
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
