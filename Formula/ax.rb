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
  version "0.5.1827-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1827-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ab490229810146727ca9e988878fc69b57fe7cac705f0630389d858dd9cfe548"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1827-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "efce1a31e93fb5b196a9d141120774dfa74e7a0c569fa0b871965eda01df71d3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1827-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9fbc9e5b06e05d662f7cb22f947c7e1e4d1108a35c73c8fe05053a1805163dd5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1827-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e849b9297f9b93d197e3b9f5d6fdc178f1685d0fd9cee3e63c2162110ec3addc"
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
