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
  version "0.5.1840-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1840-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ffe0f9294b296d7e583dbb3d659f46ef7c0fa6df831c9a8c56dd8952b8bc54a9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1840-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3627f52275d0eab0f7e7fec0f0080ce749eac41b82a931b179f674900356c919"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1840-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f91786e25699ca71c4c133a9164ac14801fb1413d530b63e50a0445ce5418dc3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1840-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1131cc520499374aaaa59ccc6b0ef73b295f983dcf33f1a8056bec28e93cbb71"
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
