#!/bin/bash

set -euo pipefail

nightly_toolchain="${NIGHTLY_TOOLCHAIN:-nightly-2026-12-08}"

# should skip if already installed
cargo +"$nightly_toolchain" install typos-cli --version 1.53.0 --locked

typos && echo "No spelling errors!"
