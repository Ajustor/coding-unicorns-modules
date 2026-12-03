# rust-lang

Rust language support for Writing Unicorns IDE.

## LSP Server

This module uses its own copy of [rust-analyzer](https://rust-analyzer.github.io/), downloaded
from its GitHub releases on first use. It is started with:

- `diagnostics.experimental.enable`: a name used without its `use` is flagged while typing;
- `check.command = "clippy"`: on each save, `cargo clippy` reports the compiler's errors and
  warnings plus clippy's lints and help (`rustup component add clippy` if it is missing).

## Features
- Syntax highlighting in VS Code's Dark+ colours (`queries/highlights.scm`)
- Hover signatures, go-to-definition, completion (via rust-analyzer)
- Diagnostics while typing and on save (via rust-analyzer and cargo clippy)
- Quick fixes (Ctrl+.), such as *Import `std::collections::HashMap`*, and completions that add
  the missing `use` (Coding Unicorns 0.27.0+)
