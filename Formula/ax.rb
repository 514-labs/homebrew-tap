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
  version "0.5.1966-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1966-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "7cbc38185b3659c516293571ed635f84d3ea2f9ea091653a3e1c961a214484be"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1966-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "501bd39fb1d71906fb8850f350b66a94da9caddd4619a561729fe760da925832"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1966-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9ddaa74f47a24cf53718da476f9269414a9dd32bc9d8d924b4bd678c8457c467"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1966-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2066b43b8e8b4b155a18688db9ff64032829419e5ebff26224222321a6983663"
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
