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
  version "0.5.2087-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2087-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ad52ac83698c43cd27952e5f3231ba5be934c2b8d626e9130f94a0e4e9260ad7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2087-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e3781ab03d1953719b8cb71347eacd213061ea539c00cf3698c461f1e07fe3ed"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2087-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d26dce861644f81f7850096f5dd6716663837157f1145618b3f7664e46b7b757"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2087-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d333021460621d00926a222de8fc44e43bccafb811f92e3fcb9f3f3ba2026744"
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
