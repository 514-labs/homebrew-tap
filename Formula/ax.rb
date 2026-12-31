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
  version "0.5.2079-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2079-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ccec7cdf2b1b5471c83537196b1cf470ffcd6b04360c8f38e3741769d3679de0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2079-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7f15e0190e8e1e587570a95af89cb1e6696b2b693d2516b3cd58449fcaf90a98"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2079-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "55488ab2c117a8e6c54cb7fc084df01c6b0bf10437daf730cd2ee3c3f94da016"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2079-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e7c3b3079da65154377268dadcecf295afb136dc5398f7ab66a889704aa28372"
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
