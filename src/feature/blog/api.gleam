import feature/blog/post
import gleam/uri
import lustre/effect
import message
import rsvp

const project_id = "grxmaekh"

const dataset_name = "production"

const groq_query =
  "*[_type == 'post'] | order(publishedAt desc) {
  title,
  slug,
  body,
  'id': _id,
  'slug': slug.current,
  'imageUrl': mainImage.asset->url,
  'created_at': _createdAt,
  'updated_at': _updatedAt,
}"

const api_base_query_url =
  "https://"
  <> project_id
  <> ".apicdn.sanity.io/v2026-01-01/data/query/"
  <> dataset_name
  <> "?query="

pub fn get_posts() -> effect.Effect(message.Message) {
  let posts_url = api_base_query_url <> uri.percent_encode(groq_query)

  rsvp.get(
    posts_url,
    rsvp.expect_json(post.decode_posts(), message.PostsFetched),
  )
}
