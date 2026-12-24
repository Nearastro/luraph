# luraph

**Luraph replica** is an open-source Lua/Luau obfuscation and protection research
project. It provides a source-to-protected-artifact pipeline that compiles Lua
source through Luau bytecode and emits a polymorphic, container-based Lua
artifact.

This repository is an independent implementation for research, testing, and
compatibility experiments. It is not affiliated with, endorsed by, or
distributed by the original Luraph project or service.

## Features

- Lua 5.4 command-line interface
- Luau v14 bytecode container generation
- Source-level control-flow flattening
- Per-build VM and loader polymorphism
- Optional anti-tamper and anti-dump protection layers
- Canonical shell mode
- Differential self-tests and protected-sample variants

## Requirements

- Lua 5.4
- `luau-compile` available in `PATH`, or configured through `LUAU_COMPILE`

For the 250-local sample and similar large scopes, use a Luau compiler build
whose `kMaxLocalCount` supports up to 255 locals.

## Quick Start

```sh
lua5.4 luraph.lua input.lua output.lua
```

Run the built-in differential test suite:

```sh
lua5.4 selftest.lua
```

Useful CLI options:

```text
--assets DIR        Set the asset directory
--container FILE    Write the intermediate container
--seed N            Use a deterministic build seed
--canonical         Use canonical shell mode
--poly / --no-poly  Enable or disable VM polymorphism
--cff / --no-cff    Enable or disable control-flow flattening
--cff-style S       branch | repeat | guarded | auto
--shell-style S     direct | wrap | helper | auto
--entry-style S     return | table | auto
--antitamper        Enable the hidden anti-tamper guard
--antidump          Enable anti-dump cleanup
--squish            Emit the three-line artifact layout
```

Example:

```sh
lua5.4 luraph.lua examples/demo.lua demo.protected.lua \
  --poly --cff --antitamper --antidump --squish
```

## Project Layout

```text
luraph.lua        Command-line entry point
selftest.lua      Differential self-test suite
COMPARISON.md     Compatibility and format comparison notes
luraph/           Compiler, container, packing, CFF, shell, and protection modules
assets/           VM, shell, and metadata assets
examples/         Small demonstration inputs and outputs
samples/          Protected samples, variants, manifests, and expected output
src/              Mirrored sample source files
tools/            Analysis utilities
```

## Responsible Use

Use this project only in software you own or are authorized to test. The
obfuscation features are intended for reverse-engineering research, software
compatibility testing, and defensive analysis. Do not use generated artifacts
to evade security controls or conceal malware.

## License

This project is licensed under the [MIT License](LICENSE).
