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
  version "0.5.1974-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1974-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "51ff1f4fce1be86f4b966567452bb3e3c43d88e5e1997df61276a673f5e61ac0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1974-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "181173a42b900472c3d41f8ff6db37b9939426ab8d9cd5ce51b7a6f2e55dd8be"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1974-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2dfe938cadb708429b91c6b0d6e5b58fe7eca4d7e7ab89329f0172c9705d6bb0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1974-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9e00280c183432e701a8e5727572aed2736a6f05524666288a3810f4da947d11"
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
