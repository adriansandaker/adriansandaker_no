import action
import feature/blog/post

pub type State {
  State(
    posts: List(post.Post),
    loading: Bool,
    error: Bool,
    current_route: action.Route,
  )
}
