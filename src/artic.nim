import asyncdispatch, httpclient, json, strutils
const api = "https://api.artic.edu/api/v1"
var headers = newHttpHeaders({
    "Connection": "keep-alive",
    "user-agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36",
    "Host": "api.artic.edu",
    "accept": "application/json"
})

proc get_artworks_list*(page:int=1): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/artworks?page=" & $page)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc search_artworks*(q:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/artworks/search?q=" & $q)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_artworks_by_id*(artworks_id:int,fields:string=""): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  let url = if fields != "":
      api & "/artworks/" & $artworks_id & "?fields=" & fields
    else:
      api & "/artworks/" & $artworks_id
  client.headers = headers
  try:
    let response = await client.get(url)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
