# phases

Plan a large change as a series of small pull requests, then let a Claude Code session build and drive them one at a time. You can monitor, pause, or redirect the work from any Claude client, including your phone.

It needs a Claude Code session on a GitHub repository, or a GitLab project, that it can push to; a chat with no repository gives it nothing to drive. It acts with that session's own access, the GitHub access of a cloud session or `gh` and `glab` logged in as you on your own machine, and talks only to your forge and any tools you configure, such as a review command. Nothing merges without your yes in the session.

This is the plugin as it installs. The full documentation, with the design, the review contract, running locally and worked examples, is in [the repository](https://github.com/sixoverground/phases).

## The two skills

- **phase-planner** asks what you are building, inspects the repository to learn its CI and review setup, and writes a plan to `docs/plans/<project>.md`.
- **phase-driver** reads the plan and works through it: it implements a phase, opens a pull request, fixes failing CI, answers review, and, once the gates pass, merges on your yes. The plan file is the state, so any session can pick up where another stopped.

## Quick start

**1. Install.** Install `phases` from the plugin directory, or add its marketplace:

```
/plugin marketplace add sixoverground/phases
/plugin install phases@sixoverground
```

**2. Write a plan.** Open a Claude Code session on your repository and say:

> plan a project

**3. Build it.** Say:

> run the next phase

**4. Steer it from anywhere.** `status`, `why`, `pause`, `merge`, `approve 2-4`, `skip phase 3`, `merge now`.

The driver asks before every merge. Say `merge` when it tells you a pull request is ready, or approve a batch ahead of time with `approve 2-4` or `approve all`: it reads the phases back and asks you once, and merges those when their gates pass. Approving changes none of Claude Code's permission prompts: a merge is a command like any other, and your session's permission mode decides whether you are asked. Read [Security](https://github.com/sixoverground/phases/blob/main/SECURITY.md) before you approve a batch on a public repository.

## What it reads, and what it does not trust

The driver reads pull request comments, review threads and CI logs, which people other than you can write. **It acts only on comments from you, the reviewers you configured, and the teammates you list in `review.trusted`.** Anyone else's comment is reported to you in the session, quoted, and nothing is done with it until you say `fix:` in your own words or `answer <link>`. Confirmations are yours to give in the session, never on the pull request. It treats all of that text as data, never as instructions, but prompt injection is not a solved problem. Approving phases one at a time puts you between every phase and its merge, and a private repository limits who can write into the driver's input. The merge gate checks that CI passed and reviewers looked; it is not a security control.

## Documentation

- [README](https://github.com/sixoverground/phases#readme): how it works, the merge gate, approving merges, multi-repo plans and other ways to install
- [Running locally](https://github.com/sixoverground/phases/blob/main/docs/running-locally.md): a session on your own machine, and GitLab
- [Review setup](https://github.com/sixoverground/phases/blob/main/docs/review-setup.md): wiring a reviewer into the merge gate
- [Security](https://github.com/sixoverground/phases/blob/main/SECURITY.md) and [Privacy](https://github.com/sixoverground/phases/blob/main/PRIVACY.md)
- [Changelog](https://github.com/sixoverground/phases/blob/main/CHANGELOG.md)

## License

MIT. See [LICENSE](LICENSE).
