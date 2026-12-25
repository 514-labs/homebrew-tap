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
  version "0.5.2019-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2019-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4a9a104246f83a28b13a22d9f4a5976e98feb569a83ef827031d60536276b399"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2019-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8665aafb2ec4ff45d704abd19393bf10853440209e73ce0b9a190ba38e1ff9fe"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2019-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6d822512616d84ca200fd019d055342f35c551fb5761375ec38e15d12d4bd8e0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2019-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6c1193fd5250b4fcc6a7770f2ac73b54174133fabc7e361add2bdbb1283726cd"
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
