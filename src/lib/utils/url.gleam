import action
import gleam/uri.{type Uri}

pub fn parse_route(uri: Uri) -> action.Route {
  case uri.path_segments(uri.path) {
    [] | [""] -> action.Blog

    ["about"] -> action.About
    ["contact"] -> action.Contact

    _ -> action.Blog
  }
}
