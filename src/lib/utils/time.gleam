import gleam/int
import gleam/time/calendar
import gleam/time/timestamp

pub fn get_formatted_time_from_string(timestring: String) -> String {
  let assert Ok(time) = timestamp.parse_rfc3339(timestring)
  let #(date, _time_of_day) = timestamp.to_calendar(time, calendar.utc_offset)
  int.to_string(date.day)
  <> ". "
  <> calendar.month_to_string(date.month)
  <> " "
  <> int.to_string(date.year)
}
