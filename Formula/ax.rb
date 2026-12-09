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
  version "0.5.1843-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1843-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d30bbd75c14a6c3817dd583feb6d31b238fe4754912a9851816f836961ca4e7a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1843-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fb303c46e0f6b3990fae219c8363d0f8547ae0e9168b026913d65d24f222ab35"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1843-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8ddcb57ac7bf4d71b1ea6300e1bcd8e128d7a40721db83c9ba8778db5fdf5abc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1843-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "52ee244d86f24cb1702b32c75ea56b568c1fead26887e8dbfdbf6d69b044b3e7"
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
