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
  version "0.5.2049-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2049-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ae5168605b03807367e8b9298d9e9ca3f0dce0b3e792da31bc2cb69559e46e3b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2049-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a934ae8118683f6dbb2c944bb6b5b7f6c9c8ad55f5cf3e8ddcb0e974d35d794b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2049-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1b4dab8f0e5bf0e98cd22f84fcbd43f793fa04e1a355c18fec7afe1c0ab433ce"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2049-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "13d8e106d8ba60f9db9b798753646581fc9e275141498e0df268ad73ddb7a962"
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
