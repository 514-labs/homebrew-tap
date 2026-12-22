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
  version "0.5.1968-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1968-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3f79693e45fca7dfbbdaccc5f4c2e3ead103cc2cf007840efefe2ba11c83f81c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1968-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "131cf98d0ab8d8147e2e9a894b847df5de5669b66be779a5ecf9b647ab4b6888"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1968-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1bfbd3d8b59ec5b9cd3139b67857f9bcf8d2a580244ca72650873a8acbd83a99"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1968-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d26eaf046c274c5b92c4eefaad2cf26d216dff93c43a8a2b4fceeb8e949a04a0"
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
