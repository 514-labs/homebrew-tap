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
  version "0.5.2066-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2066-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b805cd485e372d5a769085eb018c2b85c3a8de33cda7818a74d6c0e9ddeb231e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2066-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "e8fd00dcb14b9770635f3b9d348f845d07f3431c2f7eb526b16a62142ff301b7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2066-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9e4915eb96137d1025f47ddf785f1f1a392c7d599da081e1e50b522908073447"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2066-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "618839cadc22a5c1cc0f2cbfe3f84c55c234e219321fe9503ed0dfcc5657b7ea"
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
