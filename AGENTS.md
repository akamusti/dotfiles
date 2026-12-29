# Repository and push workflow

These instructions apply to the entire repository.

- GitHub is the primary repository: `git@github.com:akamusti/dotfiles.git`.
- Tangled is the backup: `git@tangled.org:akamusti.tngl.sh/dotfiles`.
- The main branch is `main`. `origin` fetches from GitHub.
- When the user requests a push, send the changes to both GitHub and
  Tangled. Pushing only to GitHub does not complete the request.
- Before pushing, check the destinations with `git remote -v` and
  `git remote get-url --push --all origin`. In this local checkout,
  `origin` has two push URLs; `git push origin main` updates both.
- Git remote configuration does not carry over to new clones. If a new
  clone lacks both push destinations, follow the README section titled
  "GitHub ve Tangled yedeği". Inspect any existing remote configuration
  before changing it.
- Check the result of each push separately. If either fails, report it;
  do not claim both repositories were updated. Do not force-push over
  remote history; inspect any divergent commits first.

This file alone does not authorize commits or pushes. Follow the scope
of the user's current request.
