# PodEditor Homebrew tap

[PodEditor](https://podeditor.app) is a native Mac podcast editor. This tap
installs **podctl**, its command-line tool: it reads and edits PodEditor
projects from scripts and AI agents such as Claude Code or Codex, with every
command answering in JSON.

```sh
brew install podeditor-app/tap/podctl
podctl --version
```

It needs an Apple silicon Mac with macOS 15 or later. The build is signed and
notarized by Apple, so it runs without a security prompt. To install without
Homebrew, download the installer from podeditor.app.

Exporting audio with `podctl` needs a PodEditor subscription on the same Mac.
After you subscribe or renew, open PodEditor once so `podctl` can see it.
Everything else `podctl` does is free.

Questions: hello@podeditor.app
