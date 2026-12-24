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
  version "0.5.2005-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2005-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "46047cf16a880b0e0b8ad8d1accbba6520d69da65f83d00bf29f4f4aca767c75"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2005-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "bb5c3599258fc23bde21d78e859652af2d48c275a5fbfa5ee4f54a43224aa475"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2005-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "212e965f12cdef96580da0e8abdd599355c6ff4c92e87d6e8bb26173be0baeb9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2005-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1b75c4b6edbeecd323fdb6837c51e1b694ca1f745cee7217176f2c6e9e65839b"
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
