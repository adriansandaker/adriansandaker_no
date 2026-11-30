import action
import components/page_footer/page_footer
import components/page_header/page_header
import feature/about/about_page
import feature/blog/api
import feature/blog/blog_page
import feature/contact/contact_page
import gleam/result
import gleam/uri
import lustre
import lustre/effect
import lustre/element.{type Element}
import lustre/element/html
import modem
import state

fn init(_init: Nil) {
  let route =
    modem.initial_uri()
    |> result.map(fn(uri) { uri.path_segments(uri.path) })
    |> fn(path) {
      case path {
        Ok(["home"]) -> action.Blog
        Ok(["about"]) -> action.About
        Ok(["contact"]) -> action.Contact
        _ -> action.Blog
      }
    }

  #(
    state.State(posts: [], loading: True, error: False, current_route: route),
    api.get_posts(),
  )
}

pub fn main() {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}

fn update(
  state: state.State,
  action: action.Action,
) -> #(state.State, effect.Effect(action.Action)) {
  case action {
    action.PostsFetched(Ok(posts)) -> #(
      state.State(
        posts: posts,
        loading: False,
        error: False,
        current_route: state.current_route,
      ),
      effect.none(),
    )
    action.PostsFetched(Error(_)) -> #(
      state.State(
        posts: state.posts,
        loading: False,
        error: True,
        current_route: state.current_route,
      ),
      effect.none(),
    )
    action.RouteChanged(next_route) -> #(
      state.State(
        posts: state.posts,
        loading: state.loading,
        error: state.error,
        current_route: next_route,
      ),
      effect.none(),
    )
  }
}

fn app_router(state: state.State) {
  case state.current_route {
    action.Blog -> blog_page.element(state)
    action.About -> about_page.element(state)
    action.Contact -> contact_page.element(state)
  }
}

fn view(state: state.State) -> Element(action.Action) {
  html.div([], [
    page_header.element(),
    app_router(state),
    page_footer.element(),
  ])
}
