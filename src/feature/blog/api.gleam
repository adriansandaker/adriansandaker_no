import feature/blog/post
import lustre/effect
import message
import rsvp

const api_base_url =
  "https://adriansandaker-no.ghost.io/ghost/api/content/posts?key="

const public_safe_content_key = "1d041314d958211eca62d6d9b2"

pub fn get_posts() -> effect.Effect(message.Message) {
  let posts_url = api_base_url <> public_safe_content_key
  rsvp.get(
    posts_url,
    rsvp.expect_json(post.decode_posts(), message.PostsFetched),
  )
}
