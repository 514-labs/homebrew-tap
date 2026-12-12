# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1871-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1871-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c480e82e67ca64a2d51e7d2578dbf51e6e21352a99c66946b95c7f9c7b3b12c3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1871-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "db41a0b34a36d4c0dfb15c7b6dac1e3eed94d39783353b5673c25aca82fda44a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1871-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4ce3ade315934d9105b79fb6d6e5ae27370e7ec300d2e031150f8fd944a682ef"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1871-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "965bbe5c125fb68420f29e724d5937321646317cffdd08165949270ed479340b"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
  end

  def caveats
    <<~EOS
      Sign in:
          https://app.514.ax/sign-in
          ax auth login --token <token>
      Then get oriented:
          ax auth status

      Next: create your first experiment
          ax experiment create my-first-experiment --template cli-install   # see --help for the required flags

      Learn how to use ax: `ax learn`
      Already have experiments? `ax experiment list`
    EOS
  end

  test do
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
