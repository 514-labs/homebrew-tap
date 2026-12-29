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
  version "0.5.2066-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2066-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8c179bc2ac7cd2fb998ac4c77b26697d2e38f7d89c04793d07838a00147b19c9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2066-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "500b6f2dd3c417749061c612e5f4a1ed034a2f9850829458bc175cbec5538ddd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2066-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "65df92d7512e9c95649a760f7d70d196e7f32d5276310864382ec67ef1e49637"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2066-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "160995acfc1003388c0d9ebfcdb0fe058f9f816028aecfe1533ebddbd01fec55"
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
