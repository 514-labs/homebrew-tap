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
  version "0.5.1989-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1989-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0a29c9e78e2fcb17fd058723783200550d715047c4ca58dff70855150efc1882"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1989-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "0d95e87eb4591c713f778418865cb24b035f88e248ba736836625ab1e3db36c6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1989-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "65bcdf0709c61f0e7cf5b042b97104a9009260a3e9dba49bad60ec270e1fa655"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1989-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0d2634e344970b5b1220db988e30ab5a6ff6db972656535d0fc27608de759afc"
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
