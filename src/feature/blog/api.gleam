import action
import feature/blog/post
import lustre/effect
import rsvp

const api_base_url = "https://adriansandaker-no.ghost.io/ghost/api/content/"

pub fn get_posts() -> effect.Effect(action.Action) {
  let posts_url = api_base_url <> "posts?key=1d041314d958211eca62d6d9b2"
  rsvp.get(
    posts_url,
    rsvp.expect_json(post.decode_posts(), action.PostsFetched),
  )
}
