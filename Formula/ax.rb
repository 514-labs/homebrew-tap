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
  version "0.5.2072-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2072-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f75adc01516c224f05e6439c9e408b57330aa524dd1cc8bf6241566dd4f40786"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2072-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "dfc0dab72ec11f00d2ebccfe3efbdd442e91d9628b8b46d3a838b5c3bfb71de8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2072-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ed1d6fa221d53157bf632ef29f1ee79bd45489c0f0de98756963e11eb7d20391"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2072-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fd33ed21dd8e61f55f9e5832c206cb476153b63238d6f928743f6b590090d756"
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
