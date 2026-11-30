import gleam/list
import lustre/attribute
import lustre/element
import lustre/element/html
import lustre/element/keyed

type SocialLink {
  SocialLink(icon: String, title: String, href: String)
}

const socials = [
  SocialLink("/svg/github.svg", "GitHub", "https://github.com/adriansandaker"),
  SocialLink(
    "/svg/linkedin.svg",
    "LinkedIn",
    "https://no.linkedin.com/in/adriansandaker",
  ),
  SocialLink("/svg/medium.svg", "Medium", "https://medium.com/@adrian.sandaker"),
]

pub fn element() {
  element.element("page-footer", [], [
    html.footer([], [
      html.p([], [
        html.text("Made by hand, with "),
        html.span([attribute.class("heart")], [html.text("❤")]),
        html.text(" by yours truly."),
      ]),
      keyed.ul(
        [attribute.class("socials-list")],
        list.map(socials, fn(social_link) {
          #(
            social_link.href,
            html.li([], [
              html.a([attribute.href(social_link.href)], [
                html.img([
                  attribute.src(social_link.icon),
                  attribute.width(36),
                  attribute.height(36),
                  attribute.title("My " <> social_link.title <> " page"),
                ]),
              ]),
            ]),
          )
        }),
      ),
    ]),
  ])
}
