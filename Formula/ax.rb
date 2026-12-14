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
  version "0.5.1877-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1877-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4dcfd0705472bb95d930bf362f42621f13d1b4e7a4b07881baf187a5c3fc8031"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1877-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8615b217b32fac01230ba913f358969c106db3c01641969036d9c29a3a31c810"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1877-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "41e5fa6525a59d7f8d6c32f1c57e878d2a1f081c9e4fb5f10318ff3774ad1a21"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1877-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8fdecc410b8ba5edd3cd0b0b1337c2de715f51088d4a950cf77ff7df7612dbb3"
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
