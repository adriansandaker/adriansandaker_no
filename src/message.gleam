import feature/blog/post
import gleam/uri.{type Uri}
import rsvp

pub type Route {
  Blog
  About
  Contact
}

pub fn on_route_change(uri: Uri) -> Message {
  case uri.path_segments(uri.path) {
    ["blog"] -> RouteChanged(Blog)
    ["about"] -> RouteChanged(About)
    ["contact"] -> RouteChanged(Contact)
    _ -> RouteChanged(Blog)
  }
}

pub type Message {
  PostsFetched(Result(List(post.Post), rsvp.Error(String)))
  RouteChanged(Route)
}
