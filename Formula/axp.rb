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
  version "0.5.1886-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1886-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "80153e7271070baf40a84399440c440e1bc3d03ecac4879b702125d6f42c688f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1886-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2b31f024a7e78eeb6fb3775bd5951f1881bf2c2a2f4053446965f57d23f5a991"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1886-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c378c27a2afaa5b290407bb6c0de9192d31ffe784c240fc6dbf89c9307966401"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1886-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e2ad078c004244779c28c5ce192155dbf2d321e9f36c48cfcc7c8425060078f0"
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
