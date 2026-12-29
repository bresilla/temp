# temp

Personal unified store for [temp](https://github.com/termworks/temp): Agent Skills, coding-agent profiles, project scaffolding templates, and global `AGENTS.md` rules.

## Layout

```text
.
├── skills/        # Agent Skills (agentskills.io specification)
├── agents/        # Canonical coding-agent profiles (AGENT.md)
├── templates/     # Lua-driven project scaffolding templates
├── rules/         # Global AGENTS.md rules
└── temp.toml      # Store schema marker
```

## Using the Skills

`skills/` follows the [Agent Skills specification](https://agentskills.io/specification), so any compatible tool can install directly from this repository:

```sh
# With temp
temp skill install bresilla/temp

# With npx skills / skillshare / compatible tools
npx skills add bresilla/temp
```

## Using the Full Store with `temp`

Bootstrap a new machine directly from this repository:

```sh
temp store init --from bresilla/temp
```

Or configure it in `~/.config/temp/init.lua`:

```lua
local temp = require("temp")

temp.store.repo = "bresilla/temp"
```

Then keep machines in sync:

```sh
temp store status
temp store pull
temp store push
```
