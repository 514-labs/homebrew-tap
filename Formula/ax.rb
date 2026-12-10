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
  version "0.5.1847-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1847-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f8ec6dcdac83908d6aabcdcf08315b2cd7fc4901548c317db5487799ef4cbd4a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1847-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "046ec48bfa773ac1ecf2adebfc891d41fa44510139171b26ead99c8588b91421"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1847-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1d4870d7747081c125f11ee18350e166d93af0003791bd87b4107416b1b42963"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1847-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7891b1caa77ce9c1cda13603ac5f0ffbda0a9686180201ffc3efcbaa1f81e74c"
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
