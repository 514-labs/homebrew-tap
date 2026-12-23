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
  version "0.5.1993-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1993-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a52b3d17f47782d625d5fe79bda6371975bf30fe8621306dad6a0309b2012f14"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1993-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "da770420813d2f79a6fc73e5d7110bcfb5e68457fd122411cf56eace92435f1a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1993-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "44577965e3107e50063472f9148b3d9b8b2eb077a370966adb448ba922fd2f5d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1993-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "78df05bd50b24f8549334c7ecad1e1247e35784b3f1ae010b19b8b78d55aaba9"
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
