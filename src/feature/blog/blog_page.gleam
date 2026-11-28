import gleam/list
import lib/utils/time
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/keyed
import rsvp
import state

import lustre/element/html

pub fn element(state: state.State) -> Element(message) {
  element.element("blog-page", [], [
    html.main([], [
      keyed.div(
        [attribute.class("blog-posts")],
        list.map(state.posts, fn(post) {
          #(
            post.id,
            html.div([], [
              html.h2([attribute.class("post-title")], [
                html.text("> " <> post.title),
              ]),
              html.small([attribute.class("published-time")], [
                html.text(
                  ">>> "
                  <> time.get_formatted_time_from_string(post.published_at),
                ),
              ]),
              element.unsafe_raw_html("", "section", [], post.html),
            ]),
          )
        }),
      ),
    ]),
  ])
}
