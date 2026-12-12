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
  version "0.5.1868-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1868-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d38b0e23b3dd8bc2dc350f6e2f2ca33c588bcb88ce6e277cbb69f2734cb9865c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1868-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f9d3136dd068a6901c8de763faac50fd718219c83dcd816b6b9e72d3a64f3f8c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1868-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "aa4ace3b2d0d1475f069164334aeb6752ff62eca273d0bb52c87acec862ea4c4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1868-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "711c6d00f14b1441b3d78471d4cbbb6cdc912f732f3f68e2b60c685c48ad536e"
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
