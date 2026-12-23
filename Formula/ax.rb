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
  version "0.5.1985-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1985-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1bc35b16c2ad3fd1229713b05ef205c0d0ec9c3a337f99e93e67100f01311122"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1985-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b4ff4552b9822b2acff7566c2857f50d38fd583865172c846dcba986b80e1d7e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1985-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "340f0cd65bbcca2a8803e55bcdd6fb3dd93e624b157d4ca693b542412725dccc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1985-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "035d4f078a368dea307814f5e277a53a244d832ec06e6b25b70bf8648c16a7d4"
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
