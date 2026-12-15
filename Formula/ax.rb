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
  version "0.5.1884-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1884-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1f423bf9f76f4b479962d5f2bea5d2457a5518dbfee5ec15fd2682df528bc419"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1884-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c485f0fd38c9662786fe04c35ec0b1ff893e238cbe958c5fa6c6fae24c615214"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1884-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0f33f502a078098c8aa7c42b9c8116d246f6ac55c5b5f6d364a5e5a7132386da"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1884-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "101964bef71355d9f7e6e8d456d6825dbbe9aa72b63a72a81da2efe1213a4e1c"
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
