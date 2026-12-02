import gleam/uri.{type Uri}
import message

pub fn parse_route(uri: Uri) -> message.Route {
  case uri.path_segments(uri.path) {
    [] | [""] -> message.Blog

    ["about"] -> message.About
    ["contact"] -> message.Contact

    _ -> message.Blog
  }
}
