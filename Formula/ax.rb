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
  version "0.5.1910-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1910-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "49e1e6fbf5fa1957a949e620a4b95d0153c375ecf3736e37a084b5998a633460"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1910-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "be3255be49482233267cb015337d32209b4a83e56b8f8589bf53f43e6b009e95"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1910-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d9f527db7607303897ce4266363d61b832366399ff20a8216144a5c9bc275d21"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1910-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c67f6534cee6b4cc65c394a593cfd9b420a02c083032193cf8143eefbc207736"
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
