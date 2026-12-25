# KI-Projektvorlage

**New chat. Same project.**

Plan a video series, write a book or develop software with AI. Keep even
large projects on track by saving goals, decisions and next steps in your
project folder, across chats and AI assistants.

The template is free and open source. AI services may charge fees.

[**Website**](https://thomastuul.github.io/KI-Projektvorlage/?lang=en) ·
[Start a project](#start-a-project) · [Deutsch](../README.md)

[**▶ Watch the video in English · 1:24**][video]

[![In a new chat, the AI asks which project you mean.][preview]][video]

See how to plan a photography series, save your decisions and pick up
where you left off in a new chat. English subtitles are available.

[video]: https://thomastuul.github.io/KI-Projektvorlage/?lang=en#video
[preview]: assets/video-en.jpg

## What makes this template useful?

- **Start small.** Describe your idea in your own words.
- **Plan at your own pace.** Leave questions open until you can answer them.
- **Stay in control.** The starter prompt asks the assistant to wait for
  approval.
- **Keep a record.** Save decisions and open tasks in your project folder.
- **Switch assistants.** Use the project notes to pick up where you left off.
- **Check the result.** Review each milestone against your goals.

[Beginner walkthrough in German](../EINSTEIGER.md) ·
[Examples](examples/README.md) · [Guide](README.md)

## Start a project

Use **Use this template** on GitHub or open a local copy. Give your assistant
this prompt. The source guides and script output are in German.

```text
Read prompts/gefuehrte-initialisierung.md and interview me in English.
Ask one question at a time about my audience, milestones and goals.
Explain options, accept undecided answers and summarize the plan.
Wait for my explicit approval before editing any files.
```

Choose local operation or GitHub. See [setup](INITIALISIERUNG.md) and
[assistant configuration](ASSISTENTEN.md) for Codex, Claude Code, Gemini CLI,
Copilot, Cursor and OpenCode. For local models supply instructions manually.

### Example conversation about a video series

**You** – I want to produce six photography lessons.

**Assistant** – Who will watch them?

**You** – People who just bought their first camera.

**Assistant** – We could start with a pilot episode on focus. What should
viewers be able to do afterwards?

**You** – Take a portrait with a blurred background.

Save that goal in the project folder. After the first edit, ask a beginner
to follow the instructions. Use what you learn to plan the next five episodes.

### Switching chats or assistants

Open the same folder and ask “Where are we and what comes next?” Assistants with
file access that follow the project rules update the notes after major changes
and check them against the files when a new chat starts. You can also
[request a detailed handoff](../prompts/uebergabe.md). Without file access,
share a copy of the notes with sensitive information removed.

![From the first chat through the project folder to the next chat](assets/chatwechsel-en.svg)

## Try the example

The expense tracker illustrates just one step of project work. Check a
result against a known target.

Open `docs/examples/haushalt.html` from your extracted copy in a browser. Enter
`12.50` and `0.10` separately using **Eintragen**. The total should be **12,60
€**. Reloading clears all entries.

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
writes require explicit authorization. See the [template license](../LICENSE)
and [contribution guide](../CONTRIBUTING.md). During setup, the assistant keeps
the template license and credits separate. You choose the license and credits
for your own work and can defer both decisions.

The project website and its videos are maintained separately from this template.
The ZIP download on GitHub contains the template from the main branch.
Reach analytics are maintained separately.
