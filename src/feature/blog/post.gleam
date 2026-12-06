import gleam/dynamic/decode

pub type Post {
  Post(
    body: List(Body),
    slug: String,
    title: String,
    id: String,
    created_at: String,
    updated_at: String,
  )
}

pub type Body {
  Body(children: List(Child), key: String)
}

pub type Child {
  Child(text: String, key: String)
}

pub fn decode_posts() {
  let decode_children = {
    use text <- decode.field("text", decode.string)
    use key <- decode.field("_key", decode.string)
    decode.success(Child(text:, key:))
  }

  let decode_body = {
    use children <- decode.field("children", decode.list(decode_children))
    use key <- decode.field("_key", decode.string)
    decode.success(Body(children:, key:))
  }

  let decode_post = {
    use body <- decode.field("body", decode.list(decode_body))
    use slug <- decode.field("slug", decode.string)
    use title <- decode.field("title", decode.string)
    use created_at <- decode.field("created_at", decode.string)
    use updated_at <- decode.field("updated_at", decode.string)
    use id <- decode.field("id", decode.string)

    decode.success(Post(body:, slug:, title:, created_at:, updated_at:, id:))
  }

  use posts <- decode.field("result", decode.list(decode_post))

  decode.success(posts)
}
