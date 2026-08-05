# Tenzir document templates — build recipes.
#
# Requires Typst 0.15+ (https://github.com/typst/typst).

typst := "typst"
flags := "--root . --font-path fonts"

# List available recipes.
default:
    @just --list

# Compile every example to a PDF next to its source.
build:
    #!/usr/bin/env bash
    set -euo pipefail
    for f in examples/*.typ; do
        echo "compiling $f"
        {{typst}} compile {{flags}} "$f" "${f%.typ}.pdf"
    done

# Compile a single file: `just compile examples/benchmark.typ`.
compile file:
    {{typst}} compile {{flags}} "{{file}}" "{{without_extension(file)}}.pdf"

# Watch a file and recompile on change.
watch file:
    {{typst}} watch {{flags}} "{{file}}"
