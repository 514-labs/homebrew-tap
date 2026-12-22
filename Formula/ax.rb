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
  version "0.5.1956-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1956-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "eca678d4fbcf4550a9bf8411763e267db97a030d03f8d6db55eed29ad0cb2ec2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1956-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f5e315281da4a21328cc22696df6bf11734cb2c692cfa5a89bef05c6b424d3bf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1956-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3f5ceaab7893599c43fdbed9c375ecb1dd77e2a84d586b12d3a5ca5a0217ddb0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1956-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6b2bc1d10bd8c793be01bba7ffdfd51694dcf3a167110bda7041795f7bc7f4e8"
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
