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
  version "0.5.1833-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1833-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "40153f0ae8ad6e6b05da5fc89212ffb020556b1cccdc357d08c8e6c3866731c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1833-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d021af5b440fdb11b7a6394e3f56a4b6b7c971fa0c98089bd25a73f95d79d293"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1833-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e47b4bbfad191a7b7a4e9ff01bb657372628851598f2057c0659560d845a51bf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1833-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2cf1a3273634d9920211e2d525b5ecba678cc8e11e6ae3724beede05823ef431"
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
