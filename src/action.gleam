import feature/blog/post
import gleam/uri.{type Uri}
import rsvp

pub type Route {
  Blog
  About
  Contact
}

pub fn on_route_change(uri: Uri) -> Action {
  case uri.path_segments(uri.path) {
    ["blog"] -> OnRouteChange(Blog)
    ["about"] -> OnRouteChange(About)
    ["contact"] -> OnRouteChange(Contact)
    _ -> OnRouteChange(Blog)
  }
}

pub type Action {
  PostsFetched(Result(List(post.Post), rsvp.Error(String)))
  OnRouteChange(Route)
}
