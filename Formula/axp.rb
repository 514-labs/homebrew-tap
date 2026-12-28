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
  version "0.5.2036-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2036-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "2f3e3e8e0a32993abd6bf06e24dbe84504f40c92455aa252920642fcc6de685b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2036-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b0073f54c7cf2077675cefd2f515a3a384441fb0ad39bfcab9b237dc3765b441"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2036-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8cd7cf8b5165056bba7990dbcb261d4877b295f5107cfde303f1aa4a68aa9ab0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2036-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "cd6ba4c4c47a5c8e2b8b5651bdf6a6b25532d88b84475512db81fb374acc7965"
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
