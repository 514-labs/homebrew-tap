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
  version "0.5.2039-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2039-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f1b2d2fd6ad130e298ed1b95f53e46ad60d8bc1de7b35061ea584f1aec09784c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2039-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "617cd43a35a33480eb874f1ca4cd48bc7d6cc0e0299d0c8fe61d9f3831c94608"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2039-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0a820c44592b69b4da87663a15c82108eeb604f225e283954040f2b9a8e84372"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2039-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e2a7b1e8a47d479fbe12689c6687e0be84b6e4cc3e0fa5134d3568a5d9605b00"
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
