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
  version "0.5.1926-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1926-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "9332238e79ec77c3b951015606f3057eab28d1129f596f4354b83bf70d62a8aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1926-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "66352bf301bc6bdf3d3b8baf59527c30226e86e7b2ac0a39f31b32e956532ac4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1926-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e53d5c5e2595323e7affd7e9a8d792e9bf96ce28dbe46d5e0a820768547c3db7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1926-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5817ce7bdde774749336210fee60482a93463782291a9d6343d3533d8e6499a8"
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
