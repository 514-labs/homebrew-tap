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
  version "0.5.1934-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1934-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a71c5e3c8754619e5b4ff3656c2eb8efab214c916faeafc50a8c44dc0954f9ec"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1934-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "cb63f4724b5be5c9aa2bf4344688ec6190fa44cbf11fbf80582a233a7a949e91"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1934-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6dca67fc9f03d963d1f671c083277d0186523121f6a8084d3ae4a285cd6ee6a0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1934-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b723d57d3dd4a0f4bbe15e1b4b1c3565bafc48e65c2a1eb09f84421d3cad2888"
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
