# API Summary

## What is a REST API?
A REST API is a way for two programs to talk over the internet using standard HTTP methods such as GET, POST, PUT and DELETE. Data is usually exchanged in JSON format, and each resource is identified by a URL.

## HTTP Status Codes Observed
- 200 OK: the request succeeded and the server returned the requested data.
- 404 Not Found: the requested resource does not exist at that URL.

## jq Filter Used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }` builds a new JSON object containing only the listed fields.
- `name:.name` creates a key called `name` whose value is taken from the `.name` field of the input.
- The same pattern applies to `repos`, `followers` and `joined`.
