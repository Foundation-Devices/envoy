#!/usr/bin/env bash

# SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
#
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail

FLUTTER="${FLUTTER:-flutter}"
FRB_CODEGEN="${FRB_CODEGEN:-flutter_rust_bridge_codegen}"

echo "Using Flutter: $FLUTTER"
echo "Using FRB codegen: $FRB_CODEGEN"

# Define packages that need FRB generation
PACKAGES=(
    "packages/backup"
    "packages/foundation_api"
    "packages/ngwallet"
    "packages/ur"
    "packages/shards"
    "packages/http_tor"
    "packages/qlv2"
)

for PACKAGE_DIR in "${PACKAGES[@]}"; do
    echo "Generating bindings for $PACKAGE_DIR..."

    cd "$PACKAGE_DIR"

    # get pub packages
    "$FLUTTER" pub get

    echo "Removing old generated files..."
    rm -f rust/frb_generated.rs
    rm -rf lib/src/rust
    mkdir -p lib/src/rust

    # Generate FRB
    "$FRB_CODEGEN" generate

    echo "Building Rust library..."
    cargo build --manifest-path=rust/Cargo.toml

    # if pubspec.yaml contains build_runner, run build_runner
    if [ -f "pubspec.yaml" ] && grep -E "^\s*build_runner:" pubspec.yaml; then
         echo "Running build_runner..."
        "$FLUTTER" pub run build_runner build --delete-conflicting-outputs
    fi

    echo "Formatting generated files..."

    # Return to root directory
    cd - > /dev/null

    echo "Completed $PACKAGE_DIR"
done

echo "FRB generated successfully!"
