#!/usr/bin/env bash
# Apply branch rulesets to peoplio-* repos. Requires GitHub Team (or higher).
# Usage: ./scripts/apply-team-protections.sh
set -euo pipefail

ORG="${GITHUB_ORG:-RADIS-Technologies}"
REPOS=(peoplio-backend peoplio-frontend peoplio-mobile peoplio-infra)

RULESET=$(cat <<'EOF'
{
  "name": "Protect main",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/main"],
      "exclude": []
    }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 1,
        "dismiss_stale_reviews_on_push": true,
        "required_reviewers": [],
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": true,
        "allowed_merge_methods": ["squash"]
      }
    }
  ],
  "bypass_actors": [
    {
      "actor_id": 5,
      "actor_type": "RepositoryRole",
      "bypass_mode": "always"
    }
  ]
}
EOF
)

for repo in "${REPOS[@]}"; do
  echo "=== $ORG/$repo ==="
  if gh api "repos/$ORG/$repo/rulesets" --jq '.[].name' 2>/dev/null | grep -qx 'Protect main'; then
    echo "ruleset already exists — skip create"
  else
    echo "$RULESET" | gh api -X POST "repos/$ORG/$repo/rulesets" --input - \
      --jq '{id,name,enforcement}'
  fi

  # Classic branch protection (also Team+ for private)
  gh api -X PUT "repos/$ORG/$repo/branches/main/protection" --input - <<'EOF' \
    --jq '{url}' || echo "branch protection failed (need Team?)"
{
  "required_status_checks": null,
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "required_approving_review_count": 1,
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": false
  },
  "restrictions": null,
  "required_linear_history": true,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
EOF
done

echo "Done. Optionally purchase GitHub Advanced Security and attach the GitHub recommended config."
