# REST API Interaction Summary

## 1. What is a REST API?
A REST (Representational State Transfer) API is a standardized web interface that allows software applications to communicate over HTTP using standard methods such as `GET`, `POST`, `PUT`, and `DELETE`. Clients send requests to specific resource URLs (endpoints), and the server returns structured data—most commonly in JSON format.

## 2. HTTP Status Codes Observed
- **`200 OK`:** The HTTP request succeeded, and the server returned the requested resource payload (such as the GitHub user profile JSON or the list of 100 posts from JSONPlaceholder).
- **`404 Not Found`:** The server could not locate the requested endpoint or resource (for example, querying a non-existent GitHub username or mistyped URL path).

## 3. Explanation of the `jq` Filter Used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- **`{ ... }`:** Constructs a brand-new JSON object containing only the selected fields.
- **`name:.name`:** Creates a key named `name` and maps it to the top-level `.name` value from the input JSON.
- **`repos:.public_repos`:** Renames `.public_repos` to `repos` in the output object.
- **`followers:.followers`:** Extracts the `.followers` count into the `followers` key.
- **`joined:.created_at`:** Renames the account creation timestamp `.created_at` to `joined`.
