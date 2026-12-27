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
  version "0.5.2031-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2031-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "dc5c7deb7a786f7502735467baace26fc1f2acdc3fe561f66e48b4408cbbc9c9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2031-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "caca267b857b0be962a383a21905e0bc5118df605e701de9a7df6b38443da94a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2031-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "db00f543e6c29eb5a1d6c6b975e5c3a9761cb400baae1db84b11167b94eb040f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2031-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9ccb7cc62574c979e102b90e7789ada9b0d0b8fbb72d43da446947718be19a5f"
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
