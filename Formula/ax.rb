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
  version "0.5.2030-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2030-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3519db5e1cc50dc270ec7eeba0c3fadb4320970fbeecdbe09051aef81d5412a5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2030-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c7a7baab9ffa087a57e1ee867fc933c3a5990d8e9f07838a5cebf9fd00de8edf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2030-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a3bb1fcc380a696aefbbbdc787b558b668e12a1d757435c2005d2531e25acce1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2030-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "75cdb28448b2ca9a8b31400fa641002294fc757341506322beb7345ee0b65528"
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
