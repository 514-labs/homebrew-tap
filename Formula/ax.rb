# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2088-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2088-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "b7b3853b7575dbc782a2d955875b6d3754d275f21329235d7a6235ac0e26d347"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2088-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "58b08a68a9e948f52a5daf258ab310c723956b26a722b4d730bdde6dbfeef71b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2088-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5b841615e5542be4dabaad93968d4ca4672ed6fa47fe1b30d0ba0bfe18bafe57"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2088-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "84385860b0316eb4ce7aa56ff4cc7af6aae7f4396ae5893bc159856591b55d2e"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
