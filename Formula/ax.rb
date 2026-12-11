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
  version "0.5.1860-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1860-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "28177b68bf2295b2b9bc8f4335d288e5f13e7417652947554bd090da0b2bbe24"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1860-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c3aae2f76c00324956cf3cbb05a6ac4a7a2e638fbdc9bf5718df90c6e1e46505"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1860-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "04b69272353dfa5d9229f8c534b777d50ffc166ef0bd63b3859555c1131c8e14"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1860-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f41eb2d1fbf44644636d337ea00b0ec25e1d47cbde262b76abf3cceac8cf3872"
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
