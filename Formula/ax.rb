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
  version "0.5.2081-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2081-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "45dd011385c054ecd6a31042f1841ed729a2f98e070b0a3e200cb7928d8d6061"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2081-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "09c4d965d2fb8d2a58747e6723eba6ec5650f4eb8c5db4ef5ebb2d82fe2a0349"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2081-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "16c8448c034860ae2a6e7aac0e79d9ad924fa5460110a5ff4a79e3fdd015dc54"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2081-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "889dd3efabc0f1b269333ff101565407f52de68101bb1f8a422fc5d90d905843"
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
