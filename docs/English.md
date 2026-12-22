# KI-Projektvorlage

[Project website and live demo](https://thomastuul.github.io/KI-Projektvorlage/?lang=en)

[Beginner walkthrough in German](../EINSTEIGER.md) · [Deutsch](../README.md) ·
[Examples](examples/README.md) · [Guide](README.md)

Turn an idea into a project with a written plan, shared instructions and
repeatable checks. Keep decisions in the repository so another assistant can
pick up where you left off.

## Try the example

Open `docs/examples/haushalt.html` from your extracted copy in a browser. Enter
`12.50` and `0.10` separately using **Eintragen**. The total should be **12,60
€**. Reloading clears all entries.

## Start a project

Use **Use this template** on GitHub or open a local copy. Give your assistant
this prompt. The source guides and script output are in German.

```text
Read prompts/gefuehrte-initialisierung.md and interview me in English.
Ask one question at a time about my users, the first task and how to test it.
Explain options, accept undecided answers and summarize the plan.
Wait for my explicit approval before editing any files.
```

Choose local operation or GitHub. See [setup](INITIALISIERUNG.md) and
[assistant configuration](ASSISTENTEN.md) for Codex, Claude Code, Gemini CLI,
Copilot, Cursor and OpenCode. For local models supply instructions manually.

## Try it locally

Run from the root with Bash and Unix tools.

```bash
./scripts/doctor.sh --requirements
./scripts/check.sh --minimal
./docs/examples/minimal/test.sh
```

The example checks a greeting and a missing name. The minimal check covers
structure and syntax. Template checks require Git and Ruby with YAML. Configure
real project checks before completing setup. The full `./scripts/check.sh` stops
while `.template-state` exists.

## Continue in another session

```text
Read AGENTS.md, docs/PROJECT_PLAN.md and docs/decisions/.
Summarize completed work, unresolved questions and the next test.
Wait for approval before making changes.
```

Keep sensitive data out of prompts and logs. Review tool permissions. External
writes require explicit authorization. See the [license](../LICENSE) and
[contribution guide](../CONTRIBUTING.md).
