# agent-brief (D)

A tiny, dependency-free D library (DUB package) for writing a **six-line project brief** before you hand a task to an AI coding agent such as Claude Code, Codex, Gemini CLI or a local model. Also available for [Rust](https://crates.io/crates/agent-brief), [Dart](https://pub.dev/packages/agent_brief), [Go](https://pkg.go.dev/github.com/attila-albert/agent-brief), [Elm](https://package.elm-lang.org/packages/attila-albert/elm-agent-brief/latest/), [Ruby](https://rubygems.org/gems/agent_brief) and [TypeScript on JSR](https://jsr.io/@ninjabuilder/agent-brief).

## Why

Agents do their best work when the task is small and the finish line is clear. Six lines are enough: goal, context, done when, out of scope, files, checks.

## Install

    dub add agent-brief

## Use

```d
import agent_brief;

auto b = Brief("Add a dark mode switch to Settings", "vibe.d app, theme in public/theme.css", "The switch flips the theme and the choice survives a reload", "Do not change colours outside the theme file", "views/settings.dt, public/theme.css", "dub test and a screenshot in both themes");
auto problems = check(b);
writeln(problems.length ? problems.join("\n") : build(b));
```

`check` returns a list of problems (empty means ready). `build` returns the six lines to paste into your agent.

## Licence

MIT. Made by the team behind [Ninja Builder](https://ninjabuilder.app), a desktop app for building apps with the AI plan you already pay for (Claude, ChatGPT, Gemini or a local model), with a live preview, checkpoints and playbooks.
