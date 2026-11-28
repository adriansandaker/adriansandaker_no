import gleam/time/timestamp

pub fn get_formatted_time_from_string(timestring: String) -> String {
  let assert Ok(time) = timestamp.parse_rfc3339(timestring)
  timestamp.to_http_date(time)
}
