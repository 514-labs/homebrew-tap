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
  version "0.5.1836-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1836-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f54aa3f60e75400c0e679d2326f71042c9ee7a8a5582df6c5c63968cb7be62a7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1836-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2542813fd144492480887045b5d286e74fa6d8b9e62310501819f6707b8be3de"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1836-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "46493203a1703f7a6742e0d470c49e4d128e22480c833872365da3d5d9c77cab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1836-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3a25ffc9a5d0087374b00d83f2fd9abf166e956ceed9ef939bed4b1ce84a733b"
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
