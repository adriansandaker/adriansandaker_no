import gleam/dynamic/decode

pub type Post {
  Post(
    html: String,
    slug: String,
    title: String,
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

pub fn decode_posts() {
  let decode_post = {
    use html <- decode.field("html", decode.string)
    use slug <- decode.field("slug", decode.string)
    use title <- decode.field("title", decode.string)
    use created_at <- decode.field("created_at", decode.string)
    use updated_at <- decode.field("updated_at", decode.string)
    use published_at <- decode.field("published_at", decode.string)
    use id <- decode.field("id", decode.string)
    use uuid <- decode.field("uuid", decode.string)

    decode.success(Post(
      html:,
      slug:,
      title:,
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
