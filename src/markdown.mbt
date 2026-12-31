///|
pub async fn Octorab::render_markdown(
  self : Octorab,
  text : String,
  mode? : String,
  context? : String,
) -> String {
  let payload : Map[String, Json] = Map([])
  payload["text"] = Json::string(text)
  if mode is Some(mode) {
    payload["mode"] = Json::string(mode)
  }
  if context is Some(context) {
    payload["context"] = Json::string(context)
  }
  let headers : Map[String, String] = { "Content-Type": "application/json" }
  let (_response, body) = self.request_raw(
    @http.RequestMethod::Post,
    "/markdown",
    body=@utf8.encode(Json::object(payload).stringify()),
    headers~,
  )
  @utf8.decode(body)
}

///|
pub async fn Octorab::render_markdown_raw(
  self : Octorab,
  text : String,
) -> String {
  let headers : Map[String, String] = { "Content-Type": "text/plain" }
  let (_response, body) = self.request_raw(
    @http.RequestMethod::Post,
    "/markdown/raw",
    body=@utf8.encode(text),
    headers~,
  )
  @utf8.decode(body)
}
