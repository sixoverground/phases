# Privacy

`phases` collects nothing. It has no server, no account, no analytics and no telemetry. It is two skills, written instructions that a Claude Code session follows, and it reaches nothing that session could not reach already.

## What it touches

- **Your forge.** The driver reads and writes your GitHub repositories or GitLab projects: branches, commits, pull or merge requests, comments, reviews and CI results. It does so through the access the session already has, such as a cloud session's GitHub access or `gh` and `glab` logged in as you, and only on the repository you open it on and the ones your plan names.
- **Tools you configure.** Where a plan sets a local review command, the driver runs it on your machine, and that tool's own terms apply to what it sends.
- **Your repository.** The plan, with its status, is a Markdown file in your own repository, under `docs/plans/`.
- **Your machine.** In a session on your own computer, the driver's watcher keeps small snapshots of pull request state in your temporary directory, so that a restarted watcher can tell what changed while it was down. They stay on your machine.

## What it does not do

It sends nothing to Six Overground or to anyone else. It asks for no credentials and stores none. It does not read files outside the repositories it works in, beyond what the session's own tools do.

## Claude Code itself

The session that follows these skills is Claude Code, and what it sends to Anthropic, including the code and text it works on, is covered by [Anthropic's privacy policy](https://www.anthropic.com/legal/privacy), not by this file. The same goes for your forge's own policies on what it stores.

## Questions

Open an [issue](https://github.com/sixoverground/phases/issues), or report a security problem as [SECURITY.md](SECURITY.md) describes.
