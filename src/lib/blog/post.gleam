pub type Post {
  Post(
    html: String,
    slug: String,
    id: String,
    uuid: String,
    created_at: String,
    updated_at: String,
    published_at: String,
  )
}

pub type PostsResult {
  PostResult(posts: List(Post))
}
