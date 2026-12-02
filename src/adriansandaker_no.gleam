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
import message
import model
import modem

fn init(_init: Nil) {
  let route =
    modem.initial_uri()
    |> result.map(fn(uri) { uri.path_segments(uri.path) })
    |> fn(path) {
      case path {
        Ok(["home"]) -> message.Blog
        Ok(["about"]) -> message.About
        Ok(["contact"]) -> message.Contact
        _ -> message.Blog
      }
    }

  #(
    model.Model(posts: [], loading: True, error: False, current_route: route),
    api.get_posts(),
  )
}

pub fn main() {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}

fn update(
  model: model.Model,
  message: message.Message,
) -> #(model.Model, effect.Effect(message.Message)) {
  case message {
    message.PostsFetched(Ok(posts)) -> #(
      model.Model(
        posts: posts,
        loading: False,
        error: False,
        current_route: model.current_route,
      ),
      effect.none(),
    )
    message.PostsFetched(Error(_)) -> #(
      model.Model(
        posts: model.posts,
        loading: False,
        error: True,
        current_route: model.current_route,
      ),
      effect.none(),
    )
    message.RouteChanged(next_route) -> #(
      model.Model(
        posts: model.posts,
        loading: model.loading,
        error: model.error,
        current_route: next_route,
      ),
      effect.none(),
    )
  }
}

fn app_router(model: model.Model) {
  case model.current_route {
    message.Blog -> blog_page.element(model)
    message.About -> about_page.element(model)
    message.Contact -> contact_page.element(model)
  }
}

fn view(model: model.Model) -> Element(message.Message) {
  html.div([], [
    page_header.element(),
    app_router(model),
    page_footer.element(),
  ])
}
