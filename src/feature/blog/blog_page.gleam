import gleam/list
import lib/utils/time
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/keyed
import model

import lustre/element/html

pub fn element(model: model.Model) -> Element(message) {
  element.element("blog-page", [], [
    html.main([], [
      keyed.div(
        [attribute.class("blog__posts-list")],
        list.map(model.posts, fn(post) {
          #(
            post.id,
            html.div([], [
              html.h2([attribute.class("post-title")], [
                html.text(post.title),
              ]),
              html.small([attribute.class("published-time")], [
                html.text(time.get_formatted_time_from_string(post.created_at)),
              ]),
              keyed.div(
                [],
                list.map(post.body, fn(body) {
                  #(
                    body.key,
                    keyed.element(
                      "p",
                      [],
                      list.map(body.children, fn(child) {
                        #(child.key, html.text(child.text))
                      }),
                    ),
                  )
                }),
              ),
            ]),
          )
        }),
      ),
    ]),
  ])
}
