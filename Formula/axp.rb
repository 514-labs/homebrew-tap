# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2006-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2006-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "0829440b036ed31d300624836fea9a6970bef1b960f1a5e0aa84a9ff3db453d8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2006-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6a84625e70933c2814cc54271007dd301098baee7bfbc9f2b676520d057818f0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2006-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f98b681a1820f281a81c359a61e990c94cfe0442f8565a1690f884bdf09fd1fb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2006-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fdec1a7206f50a33d031a89c503b1fb28e3bd85dd2ad32191a35144369dac8fe"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
