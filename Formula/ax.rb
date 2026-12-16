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
  version "0.5.1899-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1899-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "b27da6f1493a3a0d3f112f206ba3e86eebdf749611242882bd281ec5929656ce"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1899-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6fd9a349853bff5ec10fe4bd2ace1acfde4bbea945d74cc18c1fed3b7456197b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1899-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "32a67596009032622766fef366a05667f841596faa1ceca4407f053e5db0fb1e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1899-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1d881115b12c3309747212a32d2b54c1a6c4e7ac42371a276b4e5c3db962baee"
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
