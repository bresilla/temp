## EDITING
- STOP USING PYTHON to edit files, use built-in edit and patch tools

## OSLO (my shell; run `oslo <tool> --help` before using a tool for the first time)
- Building, testing, linting: if the project has a `.make.lua`, run `oslo make` to list its recipes and use `oslo make <recipe>` instead of calling cargo/npm/make yourself. `oslo make -n <recipe>` shows what would run.
- Lua: put the code in a `.lua` file and run `oslo file.lua`, which has the full `oslo.*` API. For pure computation use `oslo --func file.lua`, which prints what the file returns. Never pass Lua to `oslo -c`: that is shell.
- Secrets: never ask me for a token or password, and never print one. Check `oslo secret list`, then hand one to a single command with `oslo secret run VAR=NAME -- cmd` (it goes in the environment, not argv).
- History: before guessing how something is built, run or deployed, look it up: `oslo history search QUERY --cwd . --status 0 --json` (add `--since 7d` to narrow).
- Macros: my aliases, functions and scripts live in oslo. Check `oslo macros export` before assuming a command does or doesn't exist, and ask before `oslo macros add` or `remove`.
- Watching: for rerun-on-change loops use `oslo watch PATH... -- CMD` (`--restart` for long-running servers), not entr, watchexec or inotifywait.

## COMMITING TO GIT
 IN NOW WAY OR FORM YOU ARE ALLOWD TO PUT SIGNATURE IN GIT COMMITS
 GIT COMMITS SHOULD BE TITLE ONLY, AND FOLLOW CONVENTIONAL COMMITS

 commit_type(if_nneded_scope>):message_max_50_characters


## COMMENTS ON CODE
NEVER ever ever ad juation on thode comments, code comments are purely
to describode blokcks, and a code block should never be more than 20% 
lines of code compared to the implementation.

## Hexe Sub-Floats (only when `$HEXE_FLOAT=1`)
Apply this section **only** when `$HEXE_FLOAT=1` is set in the environment (you are running inside a `hexe` floating terminal). If `$HEXE_FLOAT` is unset or not `1`, ignore this completely and do not use `--sub`.

- Spawn a sub-float (a tab/chip in this float's family, e.g. for dev servers, watchers, logs, or interactive tools):
  `hexe terminal float --sub --title <name> -c "<command>"`
- Inspect family chips: `hexe api floats` (chip `0` is this parent float; children are `1`, `2`, ...; the user switches chips with `Ctrl+Alt+Up/Down`).
- Read or send input to a chip: `hexe terminal read --chip <n> -n 40` and `hexe terminal send --chip <n> "<text>" --enter`.
- Close a sub-float: `hexe terminal kill <uuid>` (or let its command exit; all sub-floats close automatically when the parent float closes).
- For all long tasks (ie. building, copying), interactive session asking user input, ALWAYS use sub-floats
