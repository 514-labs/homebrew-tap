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
  version "0.5.1942-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1942-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c629e0fbe76176dc09e20f2c8b84ba8a6f9ac6d73c2ea336b6e23f3aabba9c0e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1942-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d8c57c5104d6ea3430671c4048004c21171d837679c9e9413db274d596a7880c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1942-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "778d3c8b94aa6a41d6af48b6bd570daad3a3e4d94867c5f09bbc22179d17ce36"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1942-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1dc4d98872dec9c8994edca0e78c38c4d5d9aa78a235a3dbcd152a7ff43e52a8"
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
