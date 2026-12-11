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
  version "0.5.1858-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1858-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5614a2b1a520f50b9b43ae6240f2fc692758313b4541d6a4af36ffd85bb165b6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1858-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "187d1f8a66271bc834d8d13fd7f0b12afb514a9b8be98409310ec964d83dd7fe"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1858-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d8a6f8bfd2818cd533cc782408964514d16f61283f9960736ee1eded0e8fff56"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1858-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "14af61dd74f1a2e8886d47b5a6ffa2edcfb2a1716f370a4f31a2dd3d8ad4f4b3"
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
