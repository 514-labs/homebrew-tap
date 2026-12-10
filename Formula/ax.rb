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
  version "0.5.1849-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1849-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d58da0e7ebd2b56c51b616f3738ac0afb34d9a3c993a80c95adb112c01bccd0c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1849-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "dda5ba6b7b9aff277c13379052f6d08dcf7bd350d37749f05481a74627f0099f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1849-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3496631f65cb8d419f386518519e6fe7dac318f2eef8df6aaf1e24c24f833ba9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1849-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a47bddbb2b09bc235f6abc1122c39d0e468ac49fea55f91384705cfb8a433818"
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
