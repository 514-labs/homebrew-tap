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
  version "0.5.1844-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1844-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b108d5cf2138f9dd4dab846706f3be74376d288f94aac3853017a398aa7e7a83"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1844-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3d3923c436dba6bfc88e52528deb37f7c65c3339507ea6fe50487e654224827d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1844-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "188e027dd9d9c3a5faeb2691795b344a78b4d271f770f10e9f0df12bce08cae1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1844-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ff3c308f96ab118b7251c3e73c023042e93d24a5ce2ddb1c15c38a4f5efa1a3d"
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
