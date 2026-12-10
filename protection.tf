resource "github_repository_ruleset" "main" {
  repository  = github_repository.lab.name
  name        = "protect-main"
  target      = "branch"
  enforcement = "active"
  conditions {
    ref_name {
      include = ["refs/heads/main"]
      exclude = []
    }
  }
  rules {
    pull_request {
      required_approving_review_count = 1
      dismiss_stale_reviews_on_push   = true
    }
  }
}

resource "github_repository_collaborator" "reviewer" {
  repository = github_repository.lab.name
  username   = "EzeizaDaniel"
  permission = "push"
}
