import feature/blog/post
import message

pub type Model {
  Model(
    posts: List(post.Post),
    loading: Bool,
    error: Bool,
    current_route: message.Route,
  )
}
