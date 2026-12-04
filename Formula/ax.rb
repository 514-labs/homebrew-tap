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
  version "0.5.1831-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1831-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5209ba2e5573a27b6a8a4879dc9a28eacf17f12608bdf0dcf6b1375ad4b20cf6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1831-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "0810f759c0346e8c175b513e3c2f55ce7d9340ede277cbd57493a4fe02ecfba2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1831-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5d23434fd81e8af7370d5679307cd7160310bf2c0500dd2fe1efafc9d418b96b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1831-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "359209b0aac652b236dbb85d1133a8b193e28eb76b4a447df546b9a54ab09591"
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
