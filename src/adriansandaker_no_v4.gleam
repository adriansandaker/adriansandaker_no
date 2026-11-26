import components/page_footer/page_footer
import components/page_header/page_header
import feature/blog/api
import feature/blog/post
import gleam/list
import lustre
import lustre/attribute
import lustre/effect
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/keyed
import rsvp

fn init(_init: Nil) {
  #(State(posts: [], loading: True, error: False), api.get_posts())
}

type State {
  State(posts: List(post.Post), loading: Bool, error: Bool)
}

pub fn main() {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}

fn update(
  state: State,
  action: api.Action,
) -> #(State, effect.Effect(api.Action)) {
  case action {
    api.PostsFetched(Ok(posts)) -> #(
      State(posts: posts, loading: False, error: False),
      effect.none(),
    )
    api.PostsFetched(Error(_)) -> #(
      State(posts: state.posts, loading: False, error: True),
      effect.none(),
    )
  }
}

fn view(state: State) -> Element(api.Action) {
  html.div([], [
    page_header.element([]),
    keyed.div(
      [attribute.class("blog-posts")],
      list.map(state.posts, fn(post) {
        #(
          post.id,
          html.div([], [
            html.h2([attribute.class("post-title")], [
              html.text("> " <> post.title),
            ]),
            element.unsafe_raw_html("", "section", [], post.html),
          ]),
        )
      }),
    ),
    page_footer.element(),
  ])
}
