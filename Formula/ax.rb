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
  version "0.5.2012-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2012-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d74c2fa83cb58a6499fe7c7424b0dc8c89990254f959a6d3704182ed3025b74e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2012-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "1e643effe748135880353d5c5dae444595476b8f7f1e323521dec440984927b0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2012-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "734dca9c6244264bd3de9a69cdf289f1b7230eacff2ba97ad6773ed3df1b2e6a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2012-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b6a2393fdcdaadf52d6e73fb182525e911355430d5d8569ec173f6f18cca6619"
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
