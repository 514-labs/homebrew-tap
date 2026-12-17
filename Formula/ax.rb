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
  version "0.5.1923-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1923-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "59831e108418f8749141420ab1ca6ebb8289b7117616b08f92e3c19b3303b68d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1923-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7b313a8c9fad8f6f592b7f1843464a81ac2873cd243d9118b6a949178ad70486"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1923-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bbd328882acee2254ff7dad8f3f359925a11f877e26e81c75575d2533a8be4b6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1923-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f8ba7b0a9d36bd07546298fe739f6a845a728efaefab9bce9dfdf0dbe954db48"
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
