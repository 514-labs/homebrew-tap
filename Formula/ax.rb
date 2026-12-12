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
  version "0.5.1872-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1872-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "42e99718ef5fc5425f4e277e59f777fdd5a0aea1b82b282d70cc33026946a907"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1872-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "02240a960678e52ccc859a3830c3f2ab19b7d3ea1af5969f88184438d30b76fe"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1872-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0d47b66a27d9bd89559ced52d9b228003707fb0bf38a917ed1344499ef7ced0c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1872-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cf29f62ce0a1ae9bb416116b117022c0bf95b03a4caa85e83f5e305e005c7b64"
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
