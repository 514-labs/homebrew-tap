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
  version "0.5.1988-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1988-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "61692af6149af4bf2761db7eb2ac64ec91c14f13d88c4cc57f2b6c6b8e538de1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1988-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fd8cd3133d9c6a33a8504d40e2dc498f95cb5eddfcf80cd54e3480855fbbd859"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1988-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8e432aee6c92613960826739f174e88b3d35fb91d4d7e5d03d4719d127ca47db"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1988-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f6734a24a66c4844521b03aa09ec919bd17e0f4643cb39a92f457923d8ee3287"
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
