# Homebrew Tap for lol-lint

## Installation

```bash
brew tap jerankda/lol-lint
brew install lol-lint
```

Or in one line:

```bash
brew install jerankda/lol-lint/lol-lint
```

## Usage

```bash
lol-lint your-file.lol
```

## Updating SHA256 Checksums

After each release, update the SHA256 checksums in `lol-lint.rb`:

```bash
# Download release artifacts
curl -L -o /tmp/lol-lint-aarch64-apple-darwin.tar.gz https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-aarch64-apple-darwin.tar.gz
curl -L -o /tmp/lol-lint-x86_64-apple-darwin.tar.gz https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-x86_64-apple-darwin.tar.gz
curl -L -o /tmp/lol-lint-x86_64-unknown-linux-gnu.tar.gz https://github.com/jerankda/lol-lint/releases/download/v0.1.1/lol-lint-x86_64-unknown-linux-gnu.tar.gz

# Calculate SHA256
shasum -a 256 /tmp/lol-lint-aarch64-apple-darwin.tar.gz
shasum -a 256 /tmp/lol-lint-x86_64-apple-darwin.tar.gz
shasum -a 256 /tmp/lol-lint-x86_64-unknown-linux-gnu.tar.gz
```

Then update the placeholders in `lol-lint.rb`.
