# {{PROJECT_NAME}}

`{{PROJECT_NAME}}` is a pure-FOL library built for `fol v0.10+`.

## Adding as a Dependency

```fol
build.add_dep({
    alias = "{{snake_name}}",
    source = "git",
    target = "git+https://github.com/fol-libs/{{kebab_name}}.git",
    version = "tag:v0.1.0",
});
```

## Example

```fol
use std: pkg = {"std"};
use {{snake_name}}: pkg = {"{{snake_name}}"};

pro[] main(): int = {
    std::io::echo_str({{snake_name}}::greeting("fol"));
    return 0;
};
```
