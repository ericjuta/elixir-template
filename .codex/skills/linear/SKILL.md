---
name: linear
description: Use Symphony's linear_graphql tool for raw Linear GraphQL operations during app-server sessions.
---

# Linear GraphQL

Use this skill only when Symphony has exposed the linear_graphql tool in the current app-server session.

## Tool contract

Send one GraphQL operation per call using:

{
  "query": "query or mutation document",
  "variables": {
    "optional": "graphql variables object"
  }
}

Treat a top-level errors array as a failed operation even if the tool call itself succeeded.

## Common operations

### Query an issue by key

query IssueByKey($key: String!) {
  issue(id: $key) {
    id
    identifier
    title
    state {
      id
      name
      type
    }
    url
    description
  }
}

### Query team states for an issue

query IssueTeamStates($id: String!) {
  issue(id: $id) {
    id
    team {
      id
      key
      name
      states {
        nodes {
          id
          name
          type
        }
      }
    }
  }
}

### Create a comment

mutation CreateComment($issueId: String!, $body: String!) {
  commentCreate(input: { issueId: $issueId, body: $body }) {
    success
    comment {
      id
      url
    }
  }
}

### Update a comment

mutation UpdateComment($id: String!, $body: String!) {
  commentUpdate(id: $id, input: { body: $body }) {
    success
    comment {
      id
      body
    }
  }
}

### Move an issue to a different state

mutation MoveIssueToState($id: String!, $stateId: String!) {
  issueUpdate(id: $id, input: { stateId: $stateId }) {
    success
    issue {
      id
      identifier
      state {
        id
        name
      }
    }
  }
}
