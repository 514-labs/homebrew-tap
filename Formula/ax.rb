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
  version "0.5.2010-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2010-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2d9f86b94a431b96b490fd047d7dfa728816d5c7ccca036f311562d64a3f7f00"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2010-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f195fa1c58104d44fe78fe654bcc4a7845925c599a3f131ac35cc1b24a5a74fb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2010-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "296a14a08e9e2c2b923bfa4c9b15867223165e6bf4899ea774af8a758b562505"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2010-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ba1c208883378c05c96d25ec799f6da888d2604d8e9dd88b05d0ca9549543198"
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
