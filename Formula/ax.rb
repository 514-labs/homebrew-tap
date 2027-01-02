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
  version "0.5.2089-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2089-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "432d9debe2377fc2d46f7a393f907654308a998f89f298a91b7b8bed672998a6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2089-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d85f0d7846edb2773e5ad1e2d8096b61d5e3bec31340b0e39a86ea683a9c2255"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2089-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9111b7c4c67f9d1fbd9def24e37d0a3b3ce02574768fcc08835055c82eb097c6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2089-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9ad4cc30f6ea1fb555034c41b5c0cbfbcb1ce96aa21225a7c391469e14369d7d"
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
