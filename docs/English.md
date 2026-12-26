# KI-Projektvorlage

**New chat. Same project.** Keep goals, decisions and next steps in a folder
you can open with another assistant. Use it for a single letter, a book, an
ongoing software project or a course combining videos, exercises and an app.

[Deutsch](../README.md) ·
[Website][site] ·
[Watch the English video · 1:24][video]

## What would you like to do?

1. **[Explore](examples/fotografie/en/README.md)** – Try a new chat with a
   photography script. The whole example is in English.
2. **[Start a project](#start-a-project)** – Get a copy and create a first draft.
3. **[Bring in existing work](#bring-in-existing-work)** – Keep your originals.
4. **[Continue](#continue-in-another-session)** – Pick up from the files.
5. **[Get help](#get-help)** – Find the first step that went wrong.

For a quick task, try “Suggest two chapter titles for a photography book.”
Choose one and you are done. No folder or forms needed.

Describe your goal in your own words. If your assistant can open the template
folder, this prompt works for all five paths.

```text
Read prompts/einsteiger.md and guide me through the right starting point.
Ask one question at a time. Wait for my explicit approval before making
changes. Use English for our conversation and my project notes.
```

With a text-only chat, use this self-contained version.

```text
Help me explore an example, start a project, bring in existing work,
continue or solve a problem. Ask which one if unclear. Work in English.
Ask one question at a time. Accept “undecided”. Agree on a small first
result, what stays untouched and how I can check the result. Wait for
my approval before drafting it. I will save the files and run any checks.
```

## Start a project

1. Open [the template on GitHub](https://github.com/thomastuul/KI-Projektvorlage).
   Choose **Code → Download ZIP**. You can do this without a GitHub account.
2. Extract the ZIP into a **new folder**. Open it until you see `README.md`,
   `docs` and `prompts` together. Keep the ZIP as a clean copy.
3. Open this folder in your assistant and send the starter prompt above.
   Ask which files it can read and what you will need to do yourself.
   The source instructions and script output are in German. Ask the assistant
   to translate any relevant details. A basic project needs no installation,
   Bash or Git.

### Example conversation about a video series

**You** – I want to make six photography lessons.

**Assistant** – Who will watch them?

**You** – People who just bought their first camera.

**Assistant** – What should they be able to do after the first minute?

**You** – Take two photos and tell which subject is in focus.

### Turn the conversation into a first result

**Plan.** Ask for a short plan with the goal, the first result and an
acceptance test. Here the first result is a one-minute script. A beginner
should be able to follow it and identify what is sharp in both photos.
Leave the remaining lessons for later.

**Set up and draft.** Review the proposed files, risks and checks. Once
the scope is clear, you could say “Set up the agreed basic project in my
copy. Draft only the first script in PILOT.md and update the project notes.
Keep the originals safe. Do not install, purchase or publish anything.”

**Finish setup in a full copy.** Ask the assistant to follow
`docs/INITIALISIERUNG.md` and explain each step in English. A basic project
uses the hidden file `.basisprojekt` and has no active GitHub workflow.
Check the plan, first handoff and links. Can you identify the next step
from the files alone? If you chose automated project checks instead,
review both a passing test and a deliberately failing test in an isolated
copy. Only after the required checks pass as expected, give separate
approval to remove `.template-state`. Check the setup again afterwards.

**Check the draft.** Open `PILOT.md` in a text editor. Read it aloud and time each
scene. Try the steps with a camera. Can a beginner reproduce both photos?
Ask for a specific revision if needed. Repeat the test, then decide whether
to accept this version. [Compare an example script](examples/fotografie/en/PILOT.md).

**Save and finish.** Confirm the notes match the files. Save and close
them. Copy the folder to a separate backup location and open the copy to
check it. Keep working in the original. Repeat for the next lesson or
confirm that the project is complete. Agree on any ongoing maintenance.
Publishing requires separate approval.

### Switching chats or assistants

The plan holds the goal and acceptance criteria. The handoff records what
happened. If you have a text-only chat, save these notes yourself. For
example, after drafting but before testing, you might have these two files.

**`docs/PROJECT_PLAN.md`** – the plan

```markdown
# Photography lessons

- Goal: Beginners learn to choose a focus point.
- First result: One script for a 60-second lesson.
- Acceptance: A beginner can repeat both shots and identify what is sharp.
```

**`docs/UEBERGABE.md`** – the handoff

```markdown
# Photography handoff

- Status: PILOT.md is ready for review. No camera test yet.
- Next step: Read the script aloud and time each scene with the camera.

## New chat

Read AGENTS.md, docs/PROJECT_PLAN.md and docs/UEBERGABE.md.
Compare them with PILOT.md. Flag gaps. Suggest the next step.
Make no changes until I approve.
```

### When a project has several parts

For a course with a book, film and app, agree on the exercise first. The
script and app tests can then progress in parallel. Keep the film on hold
until someone has compared and approved the page and the script. If two
versions disagree, identify the source of truth before editing either
version. Keep new ideas separate until you agree to change the plan.

## Bring in existing work

Keep the template in a separate folder. Make a backup and check that you
can open it. Describe the existing work and share only relevant files.

```text
I already have a project. Compare its existing files and rules with
the template in English. Start read-only. Point out conflicts and
suggest one useful addition. Preserve my originals, tests and workflows.
Keep the agreed locations for my existing plan and handoff. Use those
paths in the next chat. Explain the checks and how to undo the change.
Wait for my approval.
```

## Continue in another session

Open the same working folder. Adapt the paths below to your project.
With a text-only assistant, paste the relevant
notes and drafts after removing private details. A new chat may have no
access to earlier messages.

```text
Continue in English. Read AGENTS.md, docs/PROJECT_PLAN.md,
docs/UEBERGABE.md and relevant decisions if available. Compare them
with the actual work. What is complete, what is missing or unverified
and what should we do next? Make no changes. Prior permissions have expired.
```

Check that the answer distinguishes a draft from a tested or accepted result.
[Try the full handoff exercise](examples/fotografie/en/README.md).

## Get help

Pause changes. Check that you opened the extracted folder containing the
files. If the assistant cannot see them, paste only the relevant excerpts.
Describe the last step, what you expected and what you saw. Ask for one
read-only check and repeat the original step after any approved correction.

## What makes this template useful?

You choose how much the assistant can do. **Guided** work is the default.
You approve one step at a time. **Independent** work covers an agreed
task and its checks. **Largely autonomous** work can cover several agreed
stages within your limits and stopping points. You still decide when to
accept a result.

The template is free and open source. AI services may charge fees or send
data elsewhere. Keep secrets and personal information out of prompts and
logs. Require specific approval for deletion, installation, spending,
sharing data and external actions. Template credits and the Apache 2.0
license stay separate from your own work. You can decide on your own
license and credits later. Check rights before sharing.

## Try the example

For a separate browser exercise, open `docs/examples/haushalt.html` in your
extracted copy. Enter `12.50` and `0.10` separately. Click **Eintragen**
(Add) each time. Expect two entries totalling **12,60 €**. A negative amount
should leave the total unchanged. Reloading clears all entries.

## Try it locally

These optional technical checks need Bash and Unix tools. Run them in a
fresh template folder with executable scripts.

```bash
./scripts/doctor.sh --requirements
./scripts/check.sh --minimal
./docs/examples/minimal/test.sh
```

The first command reports tool availability. The second checks structure
and Bash syntax. The third tests a greeting and a missing name. Look for
“Beide Fälle erfolgreich.” (Both cases passed.) A full template check
with `./scripts/check.sh --template` needs additional tools including Git,
Python 3 and Ruby with YAML, even in a ZIP copy without Git history.

[![In a new chat, the AI asks which project you mean.][preview]][video]

[site]: https://ki-projektvorlage.boersenfundament.de/?lang=en#utm_source=github&utm_campaign=release_2_0_0&utm_content=en_readme
[video]: https://ki-projektvorlage.boersenfundament.de/?lang=en#anchor=video&utm_source=github&utm_campaign=release_2_0_0&utm_content=en_readme
[preview]: assets/video-en.jpg

The website, videos and analytics are maintained separately. The GitHub ZIP
contains the template from the default branch.
