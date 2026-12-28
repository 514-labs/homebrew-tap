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
  version "0.5.2044-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2044-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "99d6cb0477d03a5b649ffd742b5ccd674c523052a17357ead2272408086b1626"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2044-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b789f9261804ce05e14a529d97824346fb62ff5ddbfa84c6595667175aef3168"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2044-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "279cc0919a5a23350227f07bd44b052d0d517a3a0e73557fbeccc9aea77f6603"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2044-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f2d7636d1667531c02e17929295d33d2f943ef9b19afdae5346e6c8539282179"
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
