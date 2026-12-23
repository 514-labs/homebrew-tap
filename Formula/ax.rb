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
  version "0.5.1986-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1986-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a5015aad8e06c9a9201164355c52a2cf237deb6da6cc7a7eb2025e0c92011910"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1986-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "776848d0eacc1eba0fac0225892ef19926604ddace2fa06af701472ea70bbd6e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1986-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "db1f2285173c55076a5df958f6258e41e961e2768123a2c8577ac9b6764b8c01"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1986-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0873cdadf84b755bf767cfd90b840ecdf31b00b579e1a24c08bab6c4468a0b16"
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
