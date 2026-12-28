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
  version "0.5.2035-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2035-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "02cab6bf03063588f98d8e079be70c830ed0124822a64c8e737d6f56bcd7f9cc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2035-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ccd6a61d924d815816c7892b92bae56d9370ed8ee08e09704f9956bf75449fa5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2035-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b156d3ab6b9e1d0e14a67c4eaa43c7af619ec86aaab765772114a53885b3b4c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2035-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a2f86e37d64873d5e1a14c36b74c20d8ebb803930d92cbf4d611281df887b62e"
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
