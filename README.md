Personal kanata config for MacOS
===

This repo contains my personal kanata configuration for MacOS.

Its purpose is to map Windows shortcuts to MacOS. For more information, see <blog post link> (tbd).

## Installation

### Prerequisites

kanata must be installed via kargo

### Setup

```bash
sudo ./setup-launch.sh
```

c.f. justfile

## TODO

- [ ] Generate launch daemon plist dynamically instead of hard-coding user paths
  - Currently `com.example.kanata.plist` contains hard-coded paths specific to the original user
  - Should template the file and substitute variables like `$USER`, `$HOME`, etc.

---

