import components/page_footer/page_footer
import components/page_header/page_header
import gleam/dynamic/decode
import gleam/list
import lib/blog/post
import lustre
import lustre/effect
import lustre/element.{type Element}
import lustre/element/html
import lustre/element/keyed
import rsvp

const api_base_url = "https://adriansandaker-no.ghost.io/ghost/api/content/"

fn decode_posts() {
  let decode_post = {
    use html <- decode.field("html", decode.string)
    use slug <- decode.field("slug", decode.string)
    use created_at <- decode.field("created_at", decode.string)
    use updated_at <- decode.field("updated_at", decode.string)
    use published_at <- decode.field("published_at", decode.string)
    use id <- decode.field("id", decode.string)
    use uuid <- decode.field("uuid", decode.string)

    decode.success(post.Post(
      html:,
      slug:,
      created_at:,
      updated_at:,
      published_at:,
      id:,
      uuid:,
    ))
  }

  use posts <- decode.field("posts", decode.list(decode_post))

  decode.success(posts)
}

pub type Action {
  PostsFetched(Result(List(post.Post), rsvp.Error(String)))
}

pub fn get_posts() -> effect.Effect(Action) {
  let posts_url = api_base_url <> "posts?key=<redacted>"
  rsvp.get(posts_url, rsvp.expect_json(decode_posts(), PostsFetched))
}

fn init(_init: Nil) {
  #(State(posts: [], loading: True, error: False), get_posts())
}

type State {
  State(posts: List(post.Post), loading: Bool, error: Bool)
}

pub fn main() {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}

fn update(state: State, action: Action) -> #(State, effect.Effect(Action)) {
  case action {
    PostsFetched(Ok(posts)) -> #(
      State(posts: posts, loading: False, error: False),
      effect.none(),
    )
    PostsFetched(Error(_)) -> #(
      State(posts: state.posts, loading: False, error: True),
      effect.none(),
    )
  }
}

fn view(state: State) -> Element(Action) {
  html.div([], [
    page_header.element([]),
    keyed.div(
      [],
      list.map(state.posts, fn(post) {
        #(
          post.id,
          html.div([], [element.unsafe_raw_html("", "section", [], post.html)]),
        )
      }),
    ),
    page_footer.element(),
  ])
}
