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
  version "0.5.1916-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1916-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "59470f42eff9a0c34931210881d193653d0877d8494c22419e9f4cbb4a067cb1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1916-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8c99de08aa5af96bf1803d438abc9482ac522e0b98dae3b575758d5307cc7c94"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1916-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "de8752975b29c021441f5f717596003a17a1e842f3123f52ae43d52a63628d94"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1916-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "59e7f8e61ecb86202bea4f222b489105a9c6912f1489612f2b54cf4bb4d542c3"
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
