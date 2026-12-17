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
  version "0.5.1924-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1924-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "47fa07927064287dac31c29fb2e4afa6326a9a506706ccdbbf9bcdc02980e98d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1924-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ff7afbc63531695d5d1daf42556d354f989fbb219bbd847261d8cb8b81ca5d52"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1924-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c3f2ab40af2a22f94f3a5fead53033288f6c45be1a729d17f2cb6ddbfe43a584"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1924-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "553c32aaaf13450dcdda085cb93371c59abf84b8bd0bb1957b5fcdd627f985ba"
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
