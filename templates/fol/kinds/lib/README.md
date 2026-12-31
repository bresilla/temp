# {{PROJECT_NAME}}

Pure-FOL library (`fol v0.10+`).

## Dependency

Add `{{kebab_name}}` in `build.fol`:

```fol
build.add_dep({
    alias = "{{snake_name}}",
    source = "git",
    target = "git+https://github.com/fol-libs/{{kebab_name}}.git",
    version = "tag:v0.1.0",
});
```

## Quick Start

```fol
use std: pkg = {"std"};
use {{snake_name}}: pkg = {"{{snake_name}}"};

pro[] main(): int = {
    std::io::echo_str({{snake_name}}::greeting("fol"));
    return 0;
};
```

## Development

```bash
oslo make fetch     # fetch git dependencies
oslo make verify    # fmt-check, check (typecheck + proofs), test
oslo make build     # build static archive (.fol/install/lib/lib{{kebab_name}}.a)
oslo make book      # build mdBook documentation under book/
```

## License

MIT — see [LICENSE](LICENSE) and [ACKNOWLEDGMENT.md](ACKNOWLEDGMENT.md).
