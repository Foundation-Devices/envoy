
# run the APK through SHA256
verify-sha sha:
  #!/usr/bin/env bash
  sha=$(shasum -a 256 release/app-release.apk | awk '{print $1}')
  echo -e "Expected SHA:\t{{sha}}"
  echo -e "Actual SHA:\t${sha}"
  if [ "$sha" = "{{sha}}" ]; then
    echo "Hashes match!"
  else
    echo "ERROR: Hashes DO NOT match!"
  fi

# https://github.com/dart-lang/build/issues/2835#issuecomment-1047849076
generate:
    rm pubspec.lock && \
    flutter packages pub get && \
    dart run build_runner build --delete-conflicting-outputs && \
    git restore pubspec.lock

bump:
    bash scripts/bump_version.sh

# Build the unsigned Android App Bundle used for public reproduction.
reproducible-build:
    ./reproducible-builds/build.sh

# Generate the unsigned Android verification artifacts through Docker.
reproducible-docker-build:
    ./reproducible-builds/docker-build.sh

# Build the AAB, universal APK, and split APK set used for verification.
build-android-artifacts:
    ./reproducible-builds/docker-build.sh

# Compare generated artifacts with a supplied AAB and APK or split directory.
verify-android-artifacts aab apk_input:
    ./reproducible-builds/verify-android-artifacts.sh "{{aab}}" "{{apk_input}}"

vendor-keyos-apis keyos:
    #!/usr/bin/env nu
    let source = "{{keyos}}" | path expand
    let workspace = open ($source | path join Cargo.toml)
    let crates = $workspace.workspace.metadata.rpc.api_crates
    let vendor = "packages/qlv2/rust/vendor/keyos"
    if ($vendor | path exists) { rm --recursive $vendor }
    for name in $crates {
        let spec = $workspace.workspace.dependencies | get $name
        let original = $source | path join $spec.path
        let target = $vendor | path join $name
        mkdir $target
        cp --force ($original | path join Cargo.toml) $target
        cp --recursive ($original | path join src) $target
        for file in (glob ($target | path join "src/**/*.rs")) {
            let text = open --raw $file | str replace --all --regex '(?m)^pub (struct|enum) ' "#[flutter_rust_bridge::frb(non_opaque)]\npub $1 "
            $text | save --force $file
        }
        let manifest = (open --raw ($target | path join Cargo.toml) | str replace "[dependencies]\n" "[dependencies]\nflutter_rust_bridge = { workspace = true }\n") + "\n[lints.rust]\nunexpected_cfgs = { level = \"warn\", check-cfg = ['cfg(frb_expand)'] }\n"
        $manifest | save --force ($target | path join Cargo.toml)
    }
    cp --force ($source | path join "LICENSES/Apache-2.0.txt") "LICENSES/Apache-2.0.txt"
    cargo fmt --manifest-path packages/qlv2/rust/Cargo.toml --all
    reuse lint

fmt:
    cargo-fmt && \
    cargo fmt --manifest-path packages/qlv2/rust/Cargo.toml --all && \
    ./scripts/format.sh

lint: fmt
    reuse lint && \
    flutter analyze && \
    cargo clippy -- -Dwarnings -A clippy::missing_safety_doc && \
    cargo clippy --manifest-path packages/qlv2/rust/Cargo.toml -- -Dwarnings -A clippy::missing_safety_doc

copy:
    localazy download
    @! ls lib/l10n/intl_*-*.arb 2>/dev/null || { echo 'error: the file above has a hyphen in its locale. intl_utils splits the locale only on "_", so no device matches it. In localazy.json, change ${lang} in the download output to ${langLsrUnderscore}, delete the file and run just copy again.' >&2; exit 1; }
    flutter pub run intl_utils:generate

maestroqa:
    GRADLE_OPTS=-Dorg.gradle.jvmargs=-Xmx8g ./scripts/run_maestro.sh --build

maestroqa-android:
    GRADLE_OPTS=-Dorg.gradle.jvmargs=-Xmx8g ./scripts/run_maestro.sh --build --android-only

maestroqa-prime:
    GRADLE_OPTS=-Dorg.gradle.jvmargs=-Xmx8g ./scripts/run_maestro.sh --build --prime-only

maestroqaios:
    ./scripts/run_ios_maestro.sh --build
